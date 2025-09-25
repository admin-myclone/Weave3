import 'dart:convert';
import 'dart:io';

import 'package:block_chain/core/sense_ext.dart';
import 'package:block_chain/utils/file_utils.dart';
import 'package:common/stable.dart';
import 'package:path/path.dart' as $path;
import 'package:pretty_logger/pretty_logger.dart';
import 'package:protobuf/protobuf.dart';
import 'package:weave_proto/tether/v1/health.pb.dart';
import 'package:weave_proto/tether/v1/positions.pb.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';

/// File extension enum for different data types
enum FileExt { json, pb, txt, jpeg, png, mp3, mpeg }

/// Handles filesystem-related operations and mappings.
class FS {
  /// The root directory for the chain.
  final Directory _dir;

  /// Creates a new FS instance.
  FS(this._dir) {
    if (!_dir.existsSync()) _dir.createSync(recursive: true);
  }

  /// Returns the data file path for a sense with the specified extension.
  ///
  /// [ext] is required and specifies which file extension to use.
  /// [sensePath] is the path for the sense in format t/hash.
  ///
  /// Returns a path in format t/c1/c2/h
  /// where c1 and c2 are the first two bytes of the hash, creating a hierarchical directory structure.
  String dataPath(String sensePath, FileExt ext) {
    // Split the path into type and hash parts
    final parts = sensePath.split('/');
    if (parts.length == 1) {
      final path = $path.join(_dir.path, sensePath);
      return '$path.${ext.name}';
    }

    assert(parts.length == 2, 'Sense path must have format t/hash: $sensePath');
    final type = parts[0];
    final hash = parts[1];

    // Use the first two characters of the hash for directory structure
    assert(hash.length >= 2, 'Hash must be at least 2 characters long: $hash');

    final c1 = hash.substring(0, 1);
    final c2 = hash.substring(1, 2);

    // Create the hierarchical path
    final path = $path.join(_dir.path, type, c1, c2, hash);
    return '$path.${ext.name}';
  }

  /// Wraps a sense and stores it in the data directory.
  ///
  /// Takes a [sense] and stores its data in the data directory under the sense's path.
  /// Returns a [Future<SenseExt>] with the data field cleared but all other fields preserved.
  Future<SenseExt> wrap(Sense sense) async {
    assert(sense.hasData(), 'Sense must have data');
    final data = sense.data;
    final ext = SenseExt.wrap(sense: sense);
    try {
      await _writeSenseData(sense.type, data, sense.path);
    } catch (e) {
      log.severe('Failed to wrap data for ${sense.path}: $e');
      rethrow;
    }

    return ext;
  }

  /// Loads data from the filesystem into a sense object.
  ///
  /// Takes a [sense] and loads its data from the filesystem.
  /// Returns a [Future<Sense>] with the data field populated.
  Future<Sense> unwrap(SenseExt senseExt) async {
    final sense = senseExt.naked.deepCopy();
    try {
      final data = await _readSenseData(sense.type, senseExt.path);
      sense.data = data;
      return sense;
    } catch (e) {
      log.severe('Failed to unwrap data for ${senseExt.path}: $e');
      rethrow;
    }
  }

  /// Reads sense data from files based on the sense type.
  ///
  /// [type] is the type of sense to read.
  /// [sensePath] is the path for the sense.
  /// Returns a [Future<Sense_Data>] with the appropriate fields populated.
  Future<Sense_Data> _readSenseData(Sense_Type type, String sensePath) async {
    final data = Sense_Data();

    // Handle each sense type appropriately
    switch (type) {
      case Sense_Type.TYPE_TEXT:
        final file = File(dataPath(sensePath, FileExt.txt));
        assert(await file.exists(), 'Text file not found for $sensePath');
        final bytes = await file.readAsBytes();
        data.text = utf8.decode(bytes);
        break;

      case Sense_Type.TYPE_AUDIO:
        // Read audio data
        final audioFile = File(dataPath(sensePath, FileExt.mp3));
        assert(await audioFile.exists(), 'Audio file not found for $sensePath');
        data.audio = await audioFile.readAsBytes();

        // Read transcription
        final textFile = File(dataPath(sensePath, FileExt.txt));
        assert(await textFile.exists(),
            'Transcription file not found for $sensePath');
        final bytes = await textFile.readAsBytes();
        data.text = utf8.decode(bytes);
        break;

      case Sense_Type.TYPE_IMAGE:
        final file = File(dataPath(sensePath, FileExt.jpeg));
        assert(await file.exists(), 'Image file not found for $sensePath');
        data.image = await file.readAsBytes();
        break;

      case Sense_Type.TYPE_POSITIONS:
        final file = File(dataPath(sensePath, FileExt.json));
        assert(await file.exists(), 'Location file not found for $sensePath');
        final json = jsonDecode(await file.readAsString());
        data.positions = Positions()..mergeFromProto3Json(json);

        // Read map image
        final mapFile = File(dataPath(sensePath, FileExt.png));
        assert(await mapFile.exists(), 'Map image not found for $sensePath');
        data.image = await mapFile.readAsBytes();
        break;

      case Sense_Type.TYPE_HEALTH:
        final file = File(dataPath(sensePath, FileExt.pb));
        assert(await file.exists(), 'Health file not found for $sensePath');
        final json = jsonDecode(await file.readAsString());
        data.health = HealthData()..mergeFromProto3Json(json);
        break;

      case Sense_Type.TYPE_UNSPECIFIED:
        throw Exception(
            'Cannot read sense data with unspecified type: $sensePath');
    }

    return data;
  }

  /// Writes sense data to a file based on its type.
  Future<void> _writeSenseData(
      Sense_Type type, Sense_Data data, String basePath) async {
    // Determine appropriate extension and handle data based on sense type
    switch (type) {
      case Sense_Type.TYPE_TEXT:
        final filePath = dataPath(basePath, FileExt.txt);
        await FileUtils.writeFileAtomic(filePath, utf8.encode(data.text));
        break;

      case Sense_Type.TYPE_AUDIO:
        // Write audio data
        final audioPath = dataPath(basePath, FileExt.mp3);
        await FileUtils.writeFileAtomic(audioPath, data.audio);

        // Write transcription
        final textPath = dataPath(basePath, FileExt.txt);
        await FileUtils.writeFileAtomic(textPath, utf8.encode(data.text));
        break;

      case Sense_Type.TYPE_IMAGE:
        final filePath = dataPath(basePath, FileExt.jpeg);
        await FileUtils.writeFileAtomic(filePath, data.image);
        break;

      case Sense_Type.TYPE_POSITIONS:
        final filePath = dataPath(basePath, FileExt.json);
        await FileUtils.writeFileAtomic(
            filePath, utf8.encode(Stable.json(data.positions)));

        // Write map image as PNG (since MapRenderer uses encodePng)
        final mapPath = dataPath(basePath, FileExt.png);
        await FileUtils.writeFileAtomic(mapPath, data.image);
        break;

      case Sense_Type.TYPE_HEALTH:
        final filePath = dataPath(basePath, FileExt.pb);
        await FileUtils.writeFileAtomic(
            filePath, utf8.encode(Stable.json(data.health)));
        break;

      case Sense_Type.TYPE_UNSPECIFIED:
        throw Exception('Cannot write sense with unspecified type: $basePath');
    }
  }
}
