abstract class RemoteConfigBlocEvent {}

class GetRvacData extends RemoteConfigBlocEvent {
  GetRvacData();
}

class SearchRvacData extends RemoteConfigBlocEvent {
  SearchRvacData(this.keyword);
  final String keyword;
}

class AddNewConfig extends RemoteConfigBlocEvent {}
