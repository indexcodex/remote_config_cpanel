import 'package:dart_client/_core/service/bloc/core_bloc.dart';
import 'package:dart_client/test/bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// FLUTTER_CLI_INJECT_BLOC_PATH
import '../../../remote_config/bloc/bloc.dart';

class BlocService {
  List<BlocProvider<dynamic>> providers = [
    // FLUTTER_CLI_INJECT_BLOC_NAME
    BlocProvider<RemoteConfigBloc>(create: (context) => RemoteConfigBloc()),
    BlocProvider<CoreBloc>(create: (context) => CoreBloc()),
    BlocProvider<TestBloc>(create: (context) => TestBloc()),
  ];
}
