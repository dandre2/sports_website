part of 'generated.dart';

class ListPostsByUserVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListPostsByUserVariablesBuilder(this._dataConnect, );
  Deserializer<ListPostsByUserData> dataDeserializer = (dynamic json)  => ListPostsByUserData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListPostsByUserData, void>> execute() {
    return ref().execute();
  }

  QueryRef<ListPostsByUserData, void> ref() {
    
    return _dataConnect.query("ListPostsByUser", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListPostsByUserPosts {
  final String id;
  final String content;
  final Timestamp createdAt;
  ListPostsByUserPosts.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  content = nativeFromJson<String>(json['content']),
  createdAt = Timestamp.fromJson(json['createdAt']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPostsByUserPosts otherTyped = other as ListPostsByUserPosts;
    return id == otherTyped.id && 
    content == otherTyped.content && 
    createdAt == otherTyped.createdAt;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, content.hashCode, createdAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['content'] = nativeToJson<String>(content);
    json['createdAt'] = createdAt.toJson();
    return json;
  }

  ListPostsByUserPosts({
    required this.id,
    required this.content,
    required this.createdAt,
  });
}

@immutable
class ListPostsByUserData {
  final List<ListPostsByUserPosts> posts;
  ListPostsByUserData.fromJson(dynamic json):
  
  posts = (json['posts'] as List<dynamic>)
        .map((e) => ListPostsByUserPosts.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPostsByUserData otherTyped = other as ListPostsByUserData;
    return posts == otherTyped.posts;
    
  }
  @override
  int get hashCode => posts.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['posts'] = posts.map((e) => e.toJson()).toList();
    return json;
  }

  ListPostsByUserData({
    required this.posts,
  });
}

