import 'package:dart_client/_core/enum/dart_client_env.dart';

class DartClientConfig {
  DartClientConfig();

  // ==================
  // Environment config
  // ==================
  //
  /// sets the app environment to determine where the app will connect
  final DartClientEnv env = DartClientEnv.staging;

  /// returns the ip address based on the given env
  ///
  String get domain {
    switch (env) {
      case DartClientEnv.staging:
        return 'https://99b5b232e688b96a116bb456cd199.de';
      case DartClientEnv.dev:
        return 'http://0.0.0.0';
      case DartClientEnv.qa:
      case DartClientEnv.uat:
      // dart io, the source of Platform.isIos/isAndroid will cause crash on flutter web
      // return Platform.isIOS ? 'http://localhost' : 'http://10.0.2.2';
      case DartClientEnv.prod:
        return 'https://myserverdomain.com'; // should point to prod domain
    }
  }

  /// the port where the app will connect
  //
  /// returns the port address based on the given env
  ///
  String get port {
    switch (env) {
      case DartClientEnv.staging:
        return '1002';
      case DartClientEnv.dev:
        return '1002';
      case DartClientEnv.qa:
      case DartClientEnv.uat:
        return '1001';
      case DartClientEnv.prod:
        return '80'; // should point to prod port
    }
  }

  /// generate the server basepath based on the given domain and port
  ///
  String get basePath => '$domain:$port';

  // =====================
  // Security config
  // =====================
  /// Enables the full request security pipeline.
  ///
  /// When enabled, all requests must include:
  ///
  /// 1. Authentication
  ///    - Requires a valid App ID token for all endpoints.
  ///    - Requires a valid access token for all protected endpoints.
  ///
  /// 2. Payload cryptography (ECC-based)
  ///    - Requests must be encrypted using device-specific key pairs.
  ///    - Responses are encrypted before being returned to the client.
  ///    - Ensures confidentiality of request/response data.
  ///
  /// 3. Replay attack protection
  ///    - Each request must include a unique nonce and timestamp (x-guard).
  ///    - Prevents duplicate or delayed request reuse within a time window.
  ///
  /// Notes:
  /// - These mechanisms are tightly coupled and designed to work together.
  /// - Disabling this flag bypasses all security layers (plaintext mode).
  /// - Certain endpoints may explicitly bypass parts of the pipeline.
  ///
  /// Default: false (intended for development or trusted environments only)
  final bool enableSecurity = false;

  // =====================
  // Authentication config
  //
  // requires enableSecurity=true to take effect
  // =====================
  //
  /// allows clients with the correct client id to connect
  /// - get your app id here: https://randomkeygen.com/
  /// - or you can create your own app id, example: abc123
  final String appId = 'YOUR_APP_ID';

  // =====================
  // Rate Limit config
  //
  // Always ON
  // =====================
  /// imposes a defined numbers of requests per second
  /// to protect the server from DOS attacks and memory pressure
  ///
  /// for a lenient rate limit: increase requestPerSecond
  /// for strict rate limit: decrease requestPerSecond
  final int requestPerSecond = 5;
  //
  /// the time window in 'millisecond' where the request is considered valid\
  /// this means that any request within this window is accepted
  ///
  /// default value is 1 second
  final int rateLimitValidityWindowMs = 1000; // 1000 millisecond window

  // ===================
  // Cryptography config
  //
  // requires enableSecurity=true to take effect
  // ===================
  //
  // validate payload size to prevent memory pressure attacks
  final int maxPayloadSize = 1024 * 1024; // 1MB or 1 million characters
  //
  /// endpoints that will ignore encryption/decryption if enableSecurity is true
  ///
  /// /handshake/init bypass encryption/decryption because
  /// this is the first endpoint that will be called,
  /// and there's no encryption keys yet
  final List<String> cryptoEndpointPassthrough = ['/handshake/init'];
}
