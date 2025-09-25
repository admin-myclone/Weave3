// ignore_for_file: deprecated_member_use, deprecated_member_use_from_same_package

import 'package:analyzer/dart/element/element.dart';
import 'package:build/build.dart';
import 'package:source_gen/source_gen.dart';
import 'package:weave_annotations/weave_annotations.dart';

/// Generator for the [Telemetry] annotation
class TelemetryGenerator extends GeneratorForAnnotation<Telemetry> {
  @override
  String generateForAnnotatedElement(
    Element element,
    ConstantReader annotation,
    BuildStep buildStep,
  ) {
    if (element is! ClassElement) {
      throw InvalidGenerationSourceError(
        'The @telemetry annotation can only be applied to classes.',
        element: element,
      );
    }

    final classElement = element;
    final buffer = StringBuffer();

    final className = classElement.name;
    final generatedClassName = '${className}Telemetry';
    buffer.writeln('class $generatedClassName extends $className {');

    // Find the private constructor
    final privateConstructor = classElement.constructors.firstWhere(
        (c) => c.name == '_',
        orElse: () => throw InvalidGenerationSourceError(
            'No private constructor found. Please add a private constructor with name "_"'));

    // Generate constructor with matching parameters
    final params = privateConstructor.parameters
        .map((p) => '${p.type} ${p.name}')
        .join(', ');
    final superParams =
        privateConstructor.parameters.map((p) => p.name).join(', ');
    buffer.writeln('  $generatedClassName($params) : super._($superParams);\n');

    for (var method in classElement.methods) {
      // Skip static methods as they can't use super
      if (method.isPublic &&
          !method.isSynthetic &&
          !method.isOperator &&
          !method.isStatic) {
        final methodName = method.name;
        final tag = '$className.$methodName';
        final returnType = method.returnType.toString();
        final isAsync = method.isAsynchronous;

        // Generate parameter lists with proper handling of named parameters
        final parameterList = _generateParameterList(method.parameters);
        final parameterNames = _generateParameterNames(method.parameters);

        // Store the original method with a different name
        buffer.write('$returnType _\$${method.name}Original($parameterList)');
        if (isAsync) buffer.write(' async');
        buffer.write(' => super.${method.name}($parameterNames);');
        buffer.writeln();
        buffer.writeln();

        // Generate the wrapped method
        buffer.write('$returnType ${method.name}($parameterList)');
        if (isAsync) buffer.write(' async');
        buffer.writeln(' {');

        // Add timing code
        buffer.writeln('  final _start = DateTime.now();');
        buffer.writeln('  try {');
        if (isAsync) {
          buffer.writeln(
              '    final _result = await _\$${method.name}Original($parameterNames);');
          buffer.writeln('    return _result;');
        } else {
          buffer.writeln(
              '    final _result = _\$${method.name}Original($parameterNames);');
          buffer.writeln('    return _result;');
        }
        buffer.writeln('  } finally {');
        buffer.writeln(
            '    final _duration = DateTime.now().difference(_start);');
        buffer.writeln('    TelemetryData.setMeasurement(');
        buffer.writeln('      \'$tag\',');
        buffer.writeln('      _duration,');
        buffer.writeln('      _start,');
        buffer.writeln('    );');
        buffer.writeln('  }');
        buffer.writeln('}');
        buffer.writeln();
      }
    }

    buffer.writeln('}');
    return buffer.toString();
  }

  /// Generates a parameter list string with proper handling of named parameters
  String _generateParameterList(List<ParameterElement> parameters) {
    final requiredParams = <String>[];
    final optionalParams = <String>[];
    final namedParams = <String>[];

    for (var param in parameters) {
      final paramStr = '${param.type} ${param.name}';

      if (param.isNamed) {
        final requiredAnnotation = param.isRequiredNamed ? 'required ' : '';
        final defaultValue =
            param.hasDefaultValue ? ' = ${param.defaultValueCode}' : '';
        namedParams.add('$requiredAnnotation$paramStr$defaultValue');
      } else if (param.isOptionalPositional) {
        final defaultValue =
            param.hasDefaultValue ? ' = ${param.defaultValueCode}' : '';
        optionalParams.add('$paramStr$defaultValue');
      } else {
        requiredParams.add(paramStr);
      }
    }

    final buffer = StringBuffer();

    // Add required parameters
    if (requiredParams.isNotEmpty) {
      buffer.write(requiredParams.join(', '));
    }

    // Add optional positional parameters
    if (optionalParams.isNotEmpty) {
      if (buffer.isNotEmpty) buffer.write(', ');
      buffer.write('[${optionalParams.join(', ')}]');
    }

    // Add named parameters
    if (namedParams.isNotEmpty) {
      if (buffer.isNotEmpty) buffer.write(', ');
      buffer.write('{${namedParams.join(', ')}}');
    }

    return buffer.toString();
  }

  /// Generates parameter names for method calls
  String _generateParameterNames(List<ParameterElement> parameters) {
    final paramNames = parameters.map((p) {
      if (p.isNamed) {
        return '${p.name}: ${p.name}';
      } else {
        return p.name;
      }
    }).join(', ');

    return paramNames;
  }
}
