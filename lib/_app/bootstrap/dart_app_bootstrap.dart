import 'dart:async';

import 'package:dart_client/_core/core.dart';

/// prepares what the app needs before running
class DartAppBootstrap {
  static FutureOr<void> init() async {
    var config = Core.config;
    var logger = Core.util.logger;
    var request = Core.util.request;
    logger.devPrintList([
      '-----------------------------',
      'Boot Strap',
      '-----------------------------',
      'bootstrap init',
      'accessible via dart_app_bootstrap.dart',
      '-----------------------------',
      'Dart Client Config',
      '-----------------------------',
      'env: ${config.env}',
      'domain: ${config.domain}',
      'port: ${config.port}',
      'basePath: ${config.basePath}',
      'enableSecurity: ${config.enableSecurity}',
      'appId: ${config.appId}',
      'requestPerSecond: ${config.requestPerSecond}',
      'rateLimitValidityWindowMs: ${config.rateLimitValidityWindowMs}',
      'maxPayloadSize: ${config.maxPayloadSize} bytes',
      'cryptoEndpointPassthrough: ${config.cryptoEndpointPassthrough}',
      '-----------------------------',
      'Dart Client Http Request',
      '-----------------------------',
      'accessToken: ${request.accessToken.isEmpty ? null : request.accessToken}',
      'serverPubkey: ${request.serverPubkey.isEmpty ? null : request.serverPubkey}',
      'clientPubkey: ${request.clientPubkey.isEmpty ? null : request.clientPubkey}',
      'clientPrvkey: ${request.clientPrvkey.isEmpty ? null : request.clientPrvkey}',
      'header: ${request.header}',
    ]);
  }
}
