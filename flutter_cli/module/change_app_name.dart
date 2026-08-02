import '../util/find_and_replace_regex.dart';
import '../util/get_user_input.dart';

Future<void> changeAppName() async {
  final appName = getUserInput(
    prompt: 'Enter new app name',
    onInputEmpty: 'App name is required.',
  );

  // android
  await findAndReplaceRegex(
    'android/app/src/main/AndroidManifest.xml',
    RegExp(r'android:label=".*?"'),
    (match) => 'android:label="$appName"',
  );

  // ios
  await findAndReplaceRegex(
    'ios/Runner/Info.plist',
    RegExp(r'(<key>CFBundleDisplayName</key>\s*<string>).*?(</string>)'),
    (match) => '${match.group(1)}$appName${match.group(2)}',
  );
  await findAndReplaceRegex(
    'ios/Runner/Info.plist',
    RegExp(r'(<key>CFBundleName</key>\s*<string>).*?(</string>)'),
    (match) => '${match.group(1)}$appName${match.group(2)}',
  );
}
