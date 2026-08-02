import 'package:dart_client/_core/config/dart_client_config.dart';
import 'package:dart_client/_core/service/service_facade.dart';
import 'package:dart_client/_core/theme/theme_facade.dart';
import 'package:dart_client/_core/util/util_facade.dart';
import 'package:dart_client/_core/widget/widget_facade.dart';

class Core {
  static const widget = WidgetFacade();
  static ThemeFacade theme = ThemeFacade();
  static ServiceFacade service = ServiceFacade();
  static UtilFacade util = UtilFacade();
  static DartClientConfig config = DartClientConfig();
}
