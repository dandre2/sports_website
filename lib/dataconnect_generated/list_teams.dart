part of 'generated.dart';

class ListTeamsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListTeamsVariablesBuilder(this._dataConnect, );
  Deserializer<ListTeamsData> dataDeserializer = (dynamic json)  => ListTeamsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListTeamsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<ListTeamsData, void> ref() {
    
    return _dataConnect.query("ListTeams", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListTeamsTeams {
  final String id;
  final String name;
  final String sport;
  ListTeamsTeams.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  sport = nativeFromJson<String>(json['sport']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListTeamsTeams otherTyped = other as ListTeamsTeams;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    sport == otherTyped.sport;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, sport.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    json['sport'] = nativeToJson<String>(sport);
    return json;
  }

  ListTeamsTeams({
    required this.id,
    required this.name,
    required this.sport,
  });
}

@immutable
class ListTeamsData {
  final List<ListTeamsTeams> teams;
  ListTeamsData.fromJson(dynamic json):
  
  teams = (json['teams'] as List<dynamic>)
        .map((e) => ListTeamsTeams.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListTeamsData otherTyped = other as ListTeamsData;
    return teams == otherTyped.teams;
    
  }
  @override
  int get hashCode => teams.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['teams'] = teams.map((e) => e.toJson()).toList();
    return json;
  }

  ListTeamsData({
    required this.teams,
  });
}

