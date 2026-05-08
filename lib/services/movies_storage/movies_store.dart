import 'dart:convert';

import 'package:movie_app/models/movies/movies.dart';
import 'package:movie_app/services/storage/local_storage.dart';

class MoviesStore {
  String favouriteKey = 'favourite_keys';
  LocalStorage localStorage = LocalStorage();

  Future<void> saveFavouriteMovies(List<Movies> favourites) async {
    final jsonList = favourites.map((movie) => movie.toJson()).toList();
    final jsonString = jsonEncode(jsonList);
    await localStorage.setValue(favouriteKey, jsonString);
  }

  Future<List<Movies>> loadFavouriteMovies() async {
    final data = await localStorage.readValue(favouriteKey);
    if (data == null) {
      return [];
    }
    final List decoded = jsonDecode(data);
    return decoded.map((movie) => Movies.fromJson(movie)).toList();
    //return jsonDecode(data).map((movie) => Movies.fromJson(movie)).toList();
  }
}
