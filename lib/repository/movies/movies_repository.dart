
import 'package:movie_app/models/movies/movies.dart';

abstract class MoviesRepository {
  Future<List<Movies>> fetchMoviesData({required int page});
}