// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'house_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HouseModel _$HouseModelFromJson(Map<String, dynamic> json) => HouseModel(
      house: json['house'] as String,
      emoji: json['emoji'] as String,
      founder: json['founder'] as String,
      colors:
          (json['colors'] as List<dynamic>).map((e) => e as String).toList(),
      animal: json['animal'] as String,
    );

Map<String, dynamic> _$HouseModelToJson(HouseModel instance) =>
    <String, dynamic>{
      'house': instance.house,
      'emoji': instance.emoji,
      'founder': instance.founder,
      'colors': instance.colors,
      'animal': instance.animal,
    };
