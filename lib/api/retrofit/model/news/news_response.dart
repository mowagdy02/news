import 'package:json_annotation/json_annotation.dart';
import 'package:news/api/retrofit/model/news/news.dart';

part 'news_response.g.dart';

@JsonSerializable()
class NewsResponse {
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "totalResults")
  final int? totalResults;
  @JsonKey(name: "articles")
  final List<News>? articles;

  NewsResponse ({
    this.status,
    this.totalResults,
    this.articles,
  });

  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    return _$NewsResponseFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$NewsResponseToJson(this);
  }
}


@JsonSerializable()
class Source {
  @JsonKey(name: "id")
  final dynamic? id;
  @JsonKey(name: "name")
  final String? name;

  Source ({
    this.id,
    this.name,
  });

  factory Source.fromJson(Map<String, dynamic> json) {
    return _$SourceFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$SourceToJson(this);
  }
}


