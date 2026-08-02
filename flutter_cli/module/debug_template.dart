import 'dart:io';

import '../util/get_user_input.dart';
import '../util/rainbow_echo.dart';
import '../util/unzip_file.dart';
import '../util/zip_file.dart';

Future<void> debugTemplate() async {
  RainbowEcho.white('(edit) Extract the feature template for editing');
  RainbowEcho.white('(save) Save changes and update the template archive');

  final userInput = getUserInput(prompt: 'Command: ').trim().toLowerCase();

  switch (userInput) {
    case 'edit':
      await _editTemplate();
      break;
    case 'save':
      await _saveTemplate();
      break;
    default:
      RainbowEcho.red('Unknown command: "$userInput".');
  }
}

// unzip the existing new feature template
Future<void> _editTemplate() async {
  const destinationDir = 'lib/feature_template';

  final userInput = getUserInput(
    prompt: 'Extract the template for editing? (y/n): ',
  );

  if (userInput.toLowerCase() != 'y') {
    RainbowEcho.yellow('Operation cancelled.');
    return;
  }

  if (await Directory(destinationDir).exists()) {
    RainbowEcho.red(
      "'$destinationDir' already exists. Remove or rename it before extracting the template.",
    );
    return;
  }

  await unzipFile('flutter_cli/asset/feature_template.zip', destinationDir);

  RainbowEcho.green(
    "Template extracted successfully.\n"
    "Edit the files in '$destinationDir', then run 'save' to update the archive.",
  );
}

// save the newly updated template
Future<void> _saveTemplate() async {
  const templateDir = 'lib/feature_template';

  final userInput = getUserInput(prompt: 'Save the updated template? (y/n): ');

  if (userInput.toLowerCase() != 'y') {
    RainbowEcho.yellow('Operation cancelled.');
    return;
  }

  if (!await Directory(templateDir).exists()) {
    RainbowEcho.red(
      "Template directory not found: '$templateDir'.\n"
      "Run 'edit' first to extract the template.",
    );
    return;
  }

  await zipFile(templateDir, 'flutter_cli/asset/feature_template.zip');

  await Directory(templateDir).delete(recursive: true);

  RainbowEcho.green(
    'Template updated successfully.\n'
    'The temporary template directory has been removed.',
  );
}
