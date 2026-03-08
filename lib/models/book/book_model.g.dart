// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookModel _$BookModelFromJson(Map<String, dynamic> json) => BookModel(
      number: (json['number'] as num).toInt(),
      title: json['title'] as String,
      originalTitle: json['originalTitle'] as String,
      releaseDate: json['releaseDate'] as String,
      description: json['description'] as String,
      pages: (json['pages'] as num).toInt(),
      cover: json['cover'] as String,
    );

Map<String, dynamic> _$BookModelToJson(BookModel instance) => <String, dynamic>{
      'number': instance.number,
      'title': instance.title,
      'originalTitle': instance.originalTitle,
      'releaseDate': instance.releaseDate,
      'description': instance.description,
      'pages': instance.pages,
      'cover': instance.cover,
    };
