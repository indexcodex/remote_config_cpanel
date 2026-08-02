import 'dart:io';

// \x1B[  - start an ANSI control sequence
// 2J     - clear the entire screen
// 1;1H   - move the cursor to the top-left corner
void clearConsole() {
  stdout.write('\x1B[2J\x1B[1;1H');
}
