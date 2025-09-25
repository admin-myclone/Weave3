//
//  Generated code. Do not modify.
//  source: tether/v1/service.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'service.pb.dart' as $0;

export 'service.pb.dart';

@$pb.GrpcServiceName('tether.v1.TetherService')
class TetherServiceClient extends $grpc.Client {
  static final _$echo = $grpc.ClientMethod<$0.EchoRequest, $0.EchoResponse>(
      '/tether.v1.TetherService/Echo',
      ($0.EchoRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.EchoResponse.fromBuffer(value));
  static final _$reverseGeocode = $grpc.ClientMethod<$0.ReverseGeocodeRequest, $0.ReverseGeocodeResponse>(
      '/tether.v1.TetherService/ReverseGeocode',
      ($0.ReverseGeocodeRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.ReverseGeocodeResponse.fromBuffer(value));

  TetherServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$0.EchoResponse> echo($0.EchoRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$echo, request, options: options);
  }

  $grpc.ResponseFuture<$0.ReverseGeocodeResponse> reverseGeocode($0.ReverseGeocodeRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$reverseGeocode, request, options: options);
  }
}

@$pb.GrpcServiceName('tether.v1.TetherService')
abstract class TetherServiceBase extends $grpc.Service {
  $core.String get $name => 'tether.v1.TetherService';

  TetherServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.EchoRequest, $0.EchoResponse>(
        'Echo',
        echo_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EchoRequest.fromBuffer(value),
        ($0.EchoResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ReverseGeocodeRequest, $0.ReverseGeocodeResponse>(
        'ReverseGeocode',
        reverseGeocode_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ReverseGeocodeRequest.fromBuffer(value),
        ($0.ReverseGeocodeResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.EchoResponse> echo_Pre($grpc.ServiceCall call, $async.Future<$0.EchoRequest> request) async {
    return echo(call, await request);
  }

  $async.Future<$0.ReverseGeocodeResponse> reverseGeocode_Pre($grpc.ServiceCall call, $async.Future<$0.ReverseGeocodeRequest> request) async {
    return reverseGeocode(call, await request);
  }

  $async.Future<$0.EchoResponse> echo($grpc.ServiceCall call, $0.EchoRequest request);
  $async.Future<$0.ReverseGeocodeResponse> reverseGeocode($grpc.ServiceCall call, $0.ReverseGeocodeRequest request);
}
