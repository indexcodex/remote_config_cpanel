import 'package:dart_client/_core/util/color/color.dart';
import 'package:dart_client/_core/util/logger/logger.dart';
import 'package:dart_client/_core/util/navigator/navigator_util.dart';
import 'package:dart_client/_core/util/overlay/overlay_util.dart';
import 'package:dart_client/_core/util/request/request.dart';
import 'package:dart_client/_core/util/unix/unix.dart';
import 'package:dart_client/_core/util/uuid/uuid_facade.dart';

class UtilFacade {
  OverlayUtil overlay = OverlayUtil();
  NavigatorUtil nav = NavigatorUtil();
  UuidFacade uuid = UuidFacade();
  UnixManager unix = UnixManager();
  DartClientHttpRequest request = DartClientHttpRequest();
  DartClientLogger logger = DartClientLogger();
  DartClientColor color = DartClientColor();
}
