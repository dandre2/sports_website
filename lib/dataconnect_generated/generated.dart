library dataconnect_generated;
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

part 'create_user.dart';

part 'list_teams.dart';

part 'follow_team.dart';

part 'list_posts_by_user.dart';







class ExampleConnector {
  
  
  CreateUserVariablesBuilder createUser () {
    return CreateUserVariablesBuilder(dataConnect, );
  }
  
  
  ListTeamsVariablesBuilder listTeams () {
    return ListTeamsVariablesBuilder(dataConnect, );
  }
  
  
  FollowTeamVariablesBuilder followTeam ({required String teamId, }) {
    return FollowTeamVariablesBuilder(dataConnect, teamId: teamId,);
  }
  
  
  ListPostsByUserVariablesBuilder listPostsByUser () {
    return ListPostsByUserVariablesBuilder(dataConnect, );
  }
  

  static ConnectorConfig connectorConfig = ConnectorConfig(
    'us-central1',
    'example',
    'practice',
  );

  ExampleConnector({required this.dataConnect});
  static ExampleConnector get instance {
    return ExampleConnector(
        dataConnect: FirebaseDataConnect.instanceFor(
            connectorConfig: connectorConfig,
            sdkType: CallerSDKType.generated));
  }

  FirebaseDataConnect dataConnect;
}

