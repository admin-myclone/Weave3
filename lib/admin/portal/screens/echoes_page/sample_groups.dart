import 'dart:core';

import 'package:weave_proto/google/protobuf/timestamp.pb.dart';
import 'package:weave_proto/tether/v1/geo.pb.dart';
import 'package:weave_proto/tether/v1/positions.pb.dart';

// Returns a list of position group pairs (name, positions)
List<(String, Positions)> createSampleGroups() {
  final groups = <(String, Positions)>[];
  final now = DateTime.now();

  // Group 0: Current position - Sitting in Lumina
  final currentGroup = Positions();
  // Inside apartment on 30th floor (~90 m altitude)
  currentGroup.positions.add(
    _createPosition(
      37.78900,
      -122.39230,
      now,
      altitude: 90.0,
      speed: 0.0,
      heading: 0,
    ),
  );

  // Walk a few steps towards the window (~5 s later)
  currentGroup.positions.add(
    _createPosition(
      37.78902,
      -122.39227,
      now.add(const Duration(seconds: 5)),
      altitude: 90.0,
      speed: 0.8,
      heading: 45,
    ),
  );

  // Turn towards kitchen (~10 s later)
  currentGroup.positions.add(
    _createPosition(
      37.78898,
      -122.39228,
      now.add(const Duration(seconds: 10)),
      altitude: 90.0,
      speed: 0.7,
      heading: 180,
    ),
  );

  // Move near bedroom (~15 s later)
  currentGroup.positions.add(
    _createPosition(
      37.78897,
      -122.39233,
      now.add(const Duration(seconds: 15)),
      altitude: 90.0,
      speed: 0.6,
      heading: 225,
    ),
  );

  // Back towards sofa (~20 s later)
  currentGroup.positions.add(
    _createPosition(
      37.78901,
      -122.39235,
      now.add(const Duration(seconds: 20)),
      altitude: 90.0,
      speed: 0.9,
      heading: 315,
    ),
  );
  // Add group with name
  groups.add(("Sitting in Lumina", currentGroup));

  // Group 1: Short Walk around Lumina SF
  final walkGroup = Positions();
  final walkStartTime1 = now.subtract(const Duration(minutes: 10));
  // Start at Lumina (Folsom & Main)
  walkGroup.positions.add(_createPosition(
    37.78900,
    -122.39230,
    walkStartTime1,
    speed: 1.3,
    heading: 0,
    altitude: 8,
  ));

  // North on Main St
  walkGroup.positions.add(_createPosition(
    37.78970,
    -122.39228,
    walkStartTime1.add(const Duration(seconds: 45)),
    speed: 1.4,
    heading: 0,
    altitude: 8,
  ));

  // Main & Howard
  walkGroup.positions.add(_createPosition(
    37.79066,
    -122.39225,
    walkStartTime1.add(const Duration(minutes: 1, seconds: 30)),
    speed: 1.4,
    heading: 90,
    altitude: 8,
  ));

  // East on Howard towards Beale
  walkGroup.positions.add(_createPosition(
    37.79064,
    -122.39105,
    walkStartTime1.add(const Duration(minutes: 2, seconds: 15)),
    speed: 1.3,
    heading: 90,
    altitude: 8,
  ));

  // South on Beale towards Folsom
  walkGroup.positions.add(_createPosition(
    37.78964,
    -122.39055,
    walkStartTime1.add(const Duration(minutes: 3)),
    speed: 1.4,
    heading: 180,
    altitude: 7,
  ));

  // West on Folsom back to Main (complete loop)
  walkGroup.positions.add(_createPosition(
    37.78900,
    -122.39230,
    walkStartTime1.add(const Duration(minutes: 4)),
    speed: 1.3,
    heading: 270,
    altitude: 8,
  ));
  groups.add(("Short Walk around Lumina", walkGroup));

  // Group 2: Walk from Lumina (Folsom & Main) to the Ferry Building
  final luminaToFerryGroup = Positions();
  final walkStartTime2 = now.subtract(const Duration(minutes: 30));

  // 1. Start at Lumina lobby (30th floor)
  luminaToFerryGroup.positions.add(_createPosition(
    37.78900,
    -122.39230,
    walkStartTime2,
    speed: 1.3,
    heading: 0,
    altitude: 90,
  ));

  // 2. North on Main St to Mission St
  luminaToFerryGroup.positions.add(_createPosition(
    37.79048,
    -122.39227,
    walkStartTime2.add(const Duration(minutes: 1)),
    speed: 1.4,
    heading: 0,
    altitude: 8,
  ));

  // 3. Continue on Main to Market St intersection
  luminaToFerryGroup.positions.add(_createPosition(
    37.79215,
    -122.39223,
    walkStartTime2.add(const Duration(minutes: 2)),
    speed: 1.4,
    heading: 0,
    altitude: 8,
  ));

  // 4. East on Market St towards Embarcadero / Spear St
  luminaToFerryGroup.positions.add(_createPosition(
    37.79290,
    -122.39120,
    walkStartTime2.add(const Duration(minutes: 3)),
    speed: 1.3,
    heading: 90,
    altitude: 7,
  ));

  // 5. Along Embarcadero promenade towards Ferry Building
  luminaToFerryGroup.positions.add(_createPosition(
    37.79420,
    -122.39220,
    walkStartTime2.add(const Duration(minutes: 4)),
    speed: 1.3,
    heading: 50,
    altitude: 6,
  ));

  // 6. Arrive at Ferry Building plaza (The Embarcadero & Market)
  luminaToFerryGroup.positions.add(_createPosition(
    37.79553,
    -122.39300,
    walkStartTime2.add(const Duration(minutes: 5)),
    speed: 1.1,
    heading: 45,
    altitude: 5,
  ));
  // Add group with name
  groups.add(("Lumina to Ferry Building", luminaToFerryGroup));

  // Group 4: Barcelona location - Relax BCN Social Weed near Mercat de la Boqueria
  final barcelonaGroup = Positions();
  final barcelonaTime = now.subtract(const Duration(days: 2));

  // Starting at Mercat de la Boqueria (Las Ramblas)
  barcelonaGroup.positions.add(_createPosition(
    41.38158,
    2.17155,
    barcelonaTime,
    speed: 0.2,
    heading: 0,
    altitude: 20,
  ));

  // Walking toward Gothic Quarter
  barcelonaGroup.positions.add(_createPosition(
    41.38220,
    2.17282,
    barcelonaTime.add(const Duration(minutes: 2)),
    speed: 1.1,
    heading: 45,
    altitude: 19,
  ));

  // Near Relax BCN Social Weed location
  barcelonaGroup.positions.add(_createPosition(
    41.38259,
    2.17357,
    barcelonaTime.add(const Duration(minutes: 4)),
    speed: 0.8,
    heading: 30,
    altitude: 18,
  ));

  // Walking along narrow street in Gothic Quarter
  barcelonaGroup.positions.add(_createPosition(
    41.38320,
    2.17410,
    barcelonaTime.add(const Duration(minutes: 6)),
    speed: 0.9,
    heading: 20,
    altitude: 18,
  ));

  // Near Plaza Real
  barcelonaGroup.positions.add(_createPosition(
    41.38022,
    2.17505,
    barcelonaTime.add(const Duration(minutes: 10)),
    speed: 0.7,
    heading: 160,
    altitude: 17,
  ));

  // Back to Las Ramblas area
  barcelonaGroup.positions.add(_createPosition(
    41.38158,
    2.17155,
    barcelonaTime.add(const Duration(minutes: 15)),
    speed: 0.4,
    heading: 270,
    altitude: 20,
  ));

  // Add group with name
  groups.add(("Barcelona Gothic Quarter", barcelonaGroup));

  // Group 3: Drive from Lumina across the Bay Bridge (I-80)
  final driveGroup = Positions();
  final driveStartTime = now.subtract(const Duration(hours: 1));

  // 1. Depart Lumina curb on Folsom St heading east
  driveGroup.positions.add(_createPosition(
    37.78900, -122.39230, driveStartTime, speed: 5.0, heading: 90,
    altitude: 8, // Lumina
  ));
  // 2. Essex St onramp entrance
  driveGroup.positions.add(_createPosition(
    37.78974,
    -122.38904,
    driveStartTime.add(const Duration(seconds: 30)),
    speed: 12.0,
    heading: 100,
    altitude: 10,
  ));
  // 3. Merge onto I-80 lower deck (SF anchorage)
  driveGroup.positions.add(_createPosition(
    37.79088,
    -122.38621,
    driveStartTime.add(const Duration(minutes: 1)),
    speed: 22.0,
    heading: 80,
    altitude: 15,
  ));
  // 4. Bay Bridge eastbound, mid-span before tunnel
  driveGroup.positions.add(_createPosition(
    37.79623,
    -122.37062,
    driveStartTime.add(const Duration(minutes: 2)),
    speed: 28.0,
    heading: 70,
    altitude: 50,
  ));
  // 5. Entering Yerba Buena Island tunnel (west portal)
  driveGroup.positions.add(_createPosition(
    37.81703,
    -122.34587,
    driveStartTime.add(const Duration(minutes: 4)),
    speed: 25.0,
    heading: 70,
    altitude: 60,
  ));
  // 6. Exiting tunnel on Treasure Island side (east portal)
  driveGroup.positions.add(_createPosition(
    37.81838,
    -122.34317,
    driveStartTime.add(const Duration(minutes: 4, seconds: 30)),
    speed: 22.0,
    heading: 80,
    altitude: 55,
  ));
  // 7. Treasure Island onramp/exit
  driveGroup.positions.add(_createPosition(
    37.82280,
    -122.32714,
    driveStartTime.add(const Duration(minutes: 6)),
    speed: 18.0,
    heading: 90,
    altitude: 40,
  ));
  // 8. East span, approaching Oakland touchdown
  driveGroup.positions.add(_createPosition(
    37.82698,
    -122.30202,
    driveStartTime.add(const Duration(minutes: 8)),
    speed: 25.0,
    heading: 85,
    altitude: 30,
  ));
  // 9. Oakland touchdown (end of bridge)
  driveGroup.positions.add(_createPosition(
    37.82589,
    -122.29466,
    driveStartTime.add(const Duration(minutes: 9)),
    speed: 10.0,
    heading: 90,
    altitude: 15,
  ));

  // Add group with name
  groups.add(("Bay Bridge Drive", driveGroup));

  return groups;
}

Position _createPosition(
  double lat,
  double lng,
  DateTime time, {
  double speed = 0,
  double altitude = 0,
  double heading = 0,
}) {
  // Create LatLng object
  final latlng = LatLng(
    latitude: lat,
    longitude: lng,
  );

  // Create position with timestamp
  return Position(
    latlng: latlng,
    accuracy: 10.0,
    altitude: altitude,
    altitudeAccuracy: 5.0,
    heading: heading,
    headingAccuracy: 5.0,
    speed: speed,
    speedAccuracy: 1.0,
    floor: null,
    timestamp: Timestamp.fromDateTime(time),
  );
}
