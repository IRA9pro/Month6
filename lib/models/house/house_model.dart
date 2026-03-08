import 'package:json_annotation/json_annotation.dart';

part 'house_model.g.dart';

@JsonSerializable()
class HouseModel {
  final String house;
  final String emoji;
  final String founder;
  final List<String> colors;
  final String animal;

  HouseModel({
    required this.house,
    required this.emoji,
    required this.founder,
    required this.colors,
    required this.animal,
  });

  factory HouseModel.fromJson(Map<String, dynamic> json) =>
      _$HouseModelFromJson(json);

  Map<String, dynamic> toJson() => _$HouseModelToJson(this);
}