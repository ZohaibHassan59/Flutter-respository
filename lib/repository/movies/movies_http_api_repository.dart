

import 'package:movie_app/config/app_urls.dart';
import 'package:movie_app/models/movies/movies.dart';
import 'package:movie_app/repository/movies/movies_repository.dart';

import '../../data/network/network_api_services.dart';

class MoviesHttpApiRepository implements MoviesRepository {
  NetworkApiServices apiServices = NetworkApiServices();

  @override
  Future<List<Movies>> fetchMoviesData({int page = 1})async {
   final response = await apiServices.getApi("${AppUrls.movieApiEndPoint}$page");
   return (response as List).map((movies) => Movies.fromJson(movies)).toList();
  }



}