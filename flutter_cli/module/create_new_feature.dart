import 'dart:io';

import '../util/find_and_replace.dart';
import '../util/get_user_input.dart';
import '../util/inject_to_hook.dart';
import '../util/rainbow_echo.dart';
import '../util/rename_file.dart';
import '../util/spaced_to_camel.dart';
import '../util/spaced_to_pascal.dart';
import '../util/spaced_to_snake.dart';
import '../util/unzip_file.dart';

Future<void> createNewFeature() async {
  final input = getUserInput(
    prompt:
        'Enter the feature name, use space as separator (e.g. hello world): ',
    onInputEmpty: 'Feature name cannot be empty.',
  );

  if (!RegExp(r'^[A-Za-z]').hasMatch(input)) {
    RainbowEcho.red('Feature name must start with a letter.');
    return;
  }

  if (!RegExp(r'^[A-Za-z0-9_ ]+$').hasMatch(input)) {
    RainbowEcho.red(
      'Feature name may only contain letters, numbers, spaces, and underscores.',
    );
    return;
  }

  final snake = spacedToSnake(input);
  final pascal = spacedToPascal(input);
  final camel = spacedToCamel(input);

  final destination = 'lib/$snake';

  if (await Directory(destination).exists()) {
    RainbowEcho.red("Feature '$snake' already exists.");
    return;
  }

  await Directory(destination).create(recursive: true);

  await unzipFile('flutter_cli/asset/feature_template.zip', destination);

  // --------------------
  // Replace placeholders
  // --------------------

  await _replaceFeaturePlaceholders(
    file: '$destination/feature_template_facade.dart',
    input: input,
    snake: snake,
    camel: camel,
    pascal: pascal,
  );

  await _replaceFeaturePlaceholders(
    file: '$destination/routes/feature_template_routes.dart',
    input: input,
    snake: snake,
    camel: camel,
    pascal: pascal,
  );

  await _replaceFeaturePlaceholders(
    file: '$destination/screen/feature_template_main_screen.dart',
    input: input,
    snake: snake,
    camel: camel,
    pascal: pascal,
  );

  await _replaceFeaturePlaceholders(
    file: '$destination/bloc/bloc.dart',
    input: input,
    snake: snake,
    camel: camel,
    pascal: pascal,
  );

  await _replaceFeaturePlaceholders(
    file: '$destination/bloc/bloc_event.dart',
    input: input,
    snake: snake,
    camel: camel,
    pascal: pascal,
  );

  await _replaceFeaturePlaceholders(
    file: '$destination/bloc/bloc_state.dart',
    input: input,
    snake: snake,
    camel: camel,
    pascal: pascal,
  );

  // ----------------------
  // Rename generated files
  // ----------------------

  await renameFile(
    '$destination/feature_template_facade.dart',
    '$destination/${snake}_facade.dart',
  );

  await renameFile(
    '$destination/routes/feature_template_routes.dart',
    '$destination/routes/${snake}_routes.dart',
  );

  await renameFile(
    '$destination/screen/feature_template_main_screen.dart',
    '$destination/screen/${snake}_main_screen.dart',
  );

  // -----------------------
  // Inject into application
  // -----------------------

  await injectToHook(
    'lib/_app/routes/dart_app_routes.dart',
    'FLUTTER_CLI_INJECT_ROUTE_PATH',
    "import '../../$snake/${snake}_facade.dart';",
  );

  await injectToHook(
    'lib/_app/routes/dart_app_routes.dart',
    'FLUTTER_CLI_INJECT_ROUTE_NAME',
    '    ..addAll(${pascal}Facade.routes)',
  );

  await injectToHook(
    'lib/_core/service/bloc/bloc_service.dart',
    'FLUTTER_CLI_INJECT_BLOC_PATH',
    "import '../../../$snake/bloc/bloc.dart';",
  );

  await injectToHook(
    'lib/_core/service/bloc/bloc_service.dart',
    'FLUTTER_CLI_INJECT_BLOC_NAME',
    '    BlocProvider<${pascal}Bloc>('
        'create: (context) => ${pascal}Bloc()),',
  );

  RainbowEcho.green("Feature 'lib/$snake' successfully created.");
}

Future<void> _replaceFeaturePlaceholders({
  required String file,
  required String input,
  required String snake,
  required String camel,
  required String pascal,
}) async {
  await findAndReplace(file, 'FeatureTemplate', pascal);
  await findAndReplace(file, 'featureTemplate', camel);
  await findAndReplace(file, 'feature_template', snake);
  await findAndReplace(file, 'feature template', input);
}
