import 'package:dart_client/_core/service/api/api_client.dart';
import 'package:dart_client/_core/service/bloc/bloc_service.dart';
import 'package:dart_client/_core/service/ecc/ecc_facade.dart';

class ServiceFacade {
  BlocService bloc = BlocService();
  ApiClient api = ApiClient();
  EccFacade ecc = EccFacade();
}
