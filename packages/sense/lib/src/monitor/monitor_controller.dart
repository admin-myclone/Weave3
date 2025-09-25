import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:sense/sense_input.dart';
import 'package:sense/src/sensors/text_sensor.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';

part 'monitor_controller.g.dart';

@riverpod
class MonitorController extends _$MonitorController {
  SenseInputType inputType = SenseInputType.none;
  List<Sense> _senses = [];

  @override
  MonitorState build() {
    return MonitorState(inputType: inputType, senses: _senses);
  }

  void setInputType(SenseInputType input) {
    inputType = input;
    state = state.copyWith(inputType: input);
  }

  void setSenses(List<Sense> senses) {
    _senses = senses;
    state = state.copyWith(senses: senses);
  }

  void reset() {
    _senses = [];
    state = state.copyWith(senses: []);
    TextSensor.instance.clear();
  }
}

@immutable
class MonitorState {
  final SenseInputType inputType;
  final List<Sense> senses;

  const MonitorState({
    required this.inputType,
    required this.senses,
  });

  MonitorState copyWith({
    SenseInputType? inputType,
    List<Sense>? senses,
  }) {
    return MonitorState(
      inputType: inputType ?? this.inputType,
      senses: senses ?? this.senses,
    );
  }
}
