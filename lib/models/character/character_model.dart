import 'package:json_annotation/json_annotation.dart';

part 'character_model.g.dart';

@JsonSerializable()
class CharacterModel {
  final String fullName;
  final String nickname;
  final String image;
  final String hogwartsHouse;
  final String birthdate;
  final String interpretedBy;

  CharacterModel({
    required this.fullName,
    required this.image,
    required this.nickname,
    required this.hogwartsHouse,
    required this.birthdate,
    required this.interpretedBy,
  });

  factory CharacterModel.fromJson(Map<String, dynamic> json) =>
      _$CharacterModelFromJson(json);

  Map<String, dynamic> toJson() => _$CharacterModelToJson(this);
}
