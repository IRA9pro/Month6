// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CharacterModel _$CharacterModelFromJson(Map<String, dynamic> json) =>
    CharacterModel(
      fullName: json['fullName'] as String,
      image: json['image'] as String,
      nickname: json['nickname'] as String,
      hogwartsHouse: json['hogwartsHouse'] as String,
      birthdate: json['birthdate'] as String,
      interpretedBy: json['interpretedBy'] as String,
    );

Map<String, dynamic> _$CharacterModelToJson(CharacterModel instance) =>
    <String, dynamic>{
      'fullName': instance.fullName,
      'nickname': instance.nickname,
      'image': instance.image,
      'hogwartsHouse': instance.hogwartsHouse,
      'birthdate': instance.birthdate,
      'interpretedBy': instance.interpretedBy,
    };
