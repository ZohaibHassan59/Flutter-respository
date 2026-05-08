// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movies.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Movies _$MoviesFromJson(Map<String, dynamic> json) => _Movies(
  id: (json['id'] as num?)?.toInt() ?? 0,
  url: json['url'] as String? ?? '',
  name: json['name'] as String? ?? '',
  type: json['type'] as String? ?? '',
  language: json['language'] as String? ?? '',
  genres:
      (json['genres'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  status: json['status'] as String? ?? '',
  runtime: (json['runtime'] as num?)?.toInt() ?? 0,
  averageRuntime: (json['averageRuntime'] as num?)?.toInt() ?? 0,
  updated: (json['updated'] as num?)?.toInt() ?? 0,
  premiered: json['premiered'] as String? ?? '',
  ended: json['ended'] as String? ?? '',
  summary: json['summary'] as String? ?? '',
  officialSite: json['officialSite'] as String? ?? '',
  rating: json['rating'] == null
      ? null
      : Rating.fromJson(json['rating'] as Map<String, dynamic>),
  image: json['image'] == null
      ? null
      : ImageModel.fromJson(json['image'] as Map<String, dynamic>),
  schedule: json['schedule'] == null
      ? null
      : Schedule.fromJson(json['schedule'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MoviesToJson(_Movies instance) => <String, dynamic>{
  'id': instance.id,
  'url': instance.url,
  'name': instance.name,
  'type': instance.type,
  'language': instance.language,
  'genres': instance.genres,
  'status': instance.status,
  'runtime': instance.runtime,
  'averageRuntime': instance.averageRuntime,
  'updated': instance.updated,
  'premiered': instance.premiered,
  'ended': instance.ended,
  'summary': instance.summary,
  'officialSite': instance.officialSite,
  'rating': instance.rating,
  'image': instance.image,
  'schedule': instance.schedule,
};

_Schedule _$ScheduleFromJson(Map<String, dynamic> json) => _Schedule(
  time: json['time'] as String? ?? '',
  days:
      (json['days'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$ScheduleToJson(_Schedule instance) => <String, dynamic>{
  'time': instance.time,
  'days': instance.days,
};

_ImageModel _$ImageModelFromJson(Map<String, dynamic> json) => _ImageModel(
  medium: json['medium'] as String? ?? '',
  original: json['original'] as String? ?? '',
);

Map<String, dynamic> _$ImageModelToJson(_ImageModel instance) =>
    <String, dynamic>{'medium': instance.medium, 'original': instance.original};

_Rating _$RatingFromJson(Map<String, dynamic> json) =>
    _Rating(average: (json['average'] as num?)?.toDouble() ?? 0.0);

Map<String, dynamic> _$RatingToJson(_Rating instance) => <String, dynamic>{
  'average': instance.average,
};
