// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chain.dart';

// **************************************************************************
// TelemetryGenerator
// **************************************************************************

class ChainTelemetry extends Chain {
  ChainTelemetry(String path) : super._(path);

  BlobExt _$getBlobOriginal(DateTime peher) => super.getBlob(peher);

  BlobExt getBlob(DateTime peher) {
    final _start = DateTime.now();
    try {
      final _result = _$getBlobOriginal(peher);
      return _result;
    } finally {
      final _duration = DateTime.now().difference(_start);
      TelemetryData.setMeasurement(
        'Chain.getBlob',
        _duration,
        _start,
      );
    }
  }

  Future<void> _$forEachBlockOriginal(
          Future<void> Function(BlockExt) callback) async =>
      super.forEachBlock(callback);

  Future<void> forEachBlock(Future<void> Function(BlockExt) callback) async {
    final _start = DateTime.now();
    try {
      final _result = await _$forEachBlockOriginal(callback);
      return _result;
    } finally {
      final _duration = DateTime.now().difference(_start);
      TelemetryData.setMeasurement(
        'Chain.forEachBlock',
        _duration,
        _start,
      );
    }
  }

  Future<void> _$initializeOriginal() async => super.initialize();

  Future<void> initialize() async {
    final _start = DateTime.now();
    try {
      final _result = await _$initializeOriginal();
      return _result;
    } finally {
      final _duration = DateTime.now().difference(_start);
      TelemetryData.setMeasurement(
        'Chain.initialize',
        _duration,
        _start,
      );
    }
  }

  Future<void> _$addSensesOriginal(List<Sense> senses) async =>
      super.addSenses(senses);

  Future<void> addSenses(List<Sense> senses) async {
    final _start = DateTime.now();
    try {
      final _result = await _$addSensesOriginal(senses);
      return _result;
    } finally {
      final _duration = DateTime.now().difference(_start);
      TelemetryData.setMeasurement(
        'Chain.addSenses',
        _duration,
        _start,
      );
    }
  }
}
