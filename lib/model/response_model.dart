import 'package:json_annotation/json_annotation.dart';
import 'character_model.dart';

part 'response_model.g.dart';

@JsonSerializable()
class ResponseModel {
  final InfoModel info;
  final List<CharacterModel> results;

  ResponseModel({required this.info, required this.results});

  factory ResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseModelToJson(this);
}

@JsonSerializable()
class InfoModel {
  final int count;
  final int pages;
  final String? next;
  final String? prev;

  InfoModel({required this.count, required this.pages, this.next, this.prev});

  factory InfoModel.fromJson(Map<String, dynamic> json) =>
      _$InfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$InfoModelToJson(this);
}
