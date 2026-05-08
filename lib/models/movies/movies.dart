
import 'package:freezed_annotation/freezed_annotation.dart';

part 'movies.freezed.dart';
part 'movies.g.dart';

@freezed
abstract class Movies with _$Movies{
  factory Movies({
    @Default(0) int? id ,
    @Default('') String? url,
    @Default('') String? name,
    @Default('') String? type,
    @Default('') String? language,
    @Default([]) List<String>? genres,
    @Default('') String? status,
    @Default(0) int? runtime,
    @Default(0) int? averageRuntime,
    @Default(0) int? updated,
    @Default('') String? premiered,
    @Default('') String? ended,
    @Default('') String? summary,
    @Default('') String? officialSite,
    Rating? rating,
    ImageModel? image,
    Schedule? schedule,


}) = _Movies;
  factory Movies.fromJson(Map<String,dynamic>json) => _$MoviesFromJson(json);
}

@freezed
abstract class Schedule with _$Schedule{
  factory Schedule({
    @Default('') String? time,
    @Default([]) List<String>? days,
}) = _Schedule;
  factory Schedule.fromJson(Map<String,dynamic>json) => _$ScheduleFromJson(json);
}
@freezed
abstract class ImageModel with _$ImageModel{
  factory ImageModel({
    @Default('') String? medium,
    @Default('') String? original,
}) =_ImageModel;

  factory ImageModel.fromJson(Map<String,dynamic>json) => _$ImageModelFromJson(json);
}

@freezed
abstract class Rating with _$Rating{
  factory Rating({
    @Default(0.0) double? average,
}) = _Rating;

  factory Rating.fromJson(Map<String,dynamic>json) => _$RatingFromJson(json);
}