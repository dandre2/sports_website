part of 'generated.dart';

class FollowTeamVariablesBuilder {
  String teamId;

  final FirebaseDataConnect _dataConnect;
  FollowTeamVariablesBuilder(this._dataConnect, {required  this.teamId,});
  Deserializer<FollowTeamData> dataDeserializer = (dynamic json)  => FollowTeamData.fromJson(jsonDecode(json));
  Serializer<FollowTeamVariables> varsSerializer = (FollowTeamVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<FollowTeamData, FollowTeamVariables>> execute() {
    return ref().execute();
  }

  MutationRef<FollowTeamData, FollowTeamVariables> ref() {
    FollowTeamVariables vars= FollowTeamVariables(teamId: teamId,);
    return _dataConnect.mutation("FollowTeam", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class FollowTeamFollowInsert {
  final String id;
  FollowTeamFollowInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final FollowTeamFollowInsert otherTyped = other as FollowTeamFollowInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  FollowTeamFollowInsert({
    required this.id,
  });
}

@immutable
class FollowTeamData {
  final FollowTeamFollowInsert follow_insert;
  FollowTeamData.fromJson(dynamic json):
  
  follow_insert = FollowTeamFollowInsert.fromJson(json['follow_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final FollowTeamData otherTyped = other as FollowTeamData;
    return follow_insert == otherTyped.follow_insert;
    
  }
  @override
  int get hashCode => follow_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['follow_insert'] = follow_insert.toJson();
    return json;
  }

  FollowTeamData({
    required this.follow_insert,
  });
}

@immutable
class FollowTeamVariables {
  final String teamId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  FollowTeamVariables.fromJson(Map<String, dynamic> json):
  
  teamId = nativeFromJson<String>(json['teamId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final FollowTeamVariables otherTyped = other as FollowTeamVariables;
    return teamId == otherTyped.teamId;
    
  }
  @override
  int get hashCode => teamId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['teamId'] = nativeToJson<String>(teamId);
    return json;
  }

  FollowTeamVariables({
    required this.teamId,
  });
}

