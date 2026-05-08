
import 'package:flutter/material.dart';
import 'package:movie_app/config/routes/routes_name.dart';
import 'package:movie_app/view/favourite_movies_screen/favourite_movies_screen.dart';
import 'package:movie_app/view/view.dart';

import '../../models/movies/movies.dart';

class Routes {
  static Route<dynamic> generateRoutes(RouteSettings setting){
    switch(setting.name){
      case RoutesName.splashScreen:
        return MaterialPageRoute(builder: (context) => SplashScreen());
      case RoutesName.movieDetailScreen:
        final movies = setting.arguments as Movies;
        return MaterialPageRoute(builder: (context) => MovieDetailScreen(movies: movies,));
      case RoutesName.movieListScreen:
        return MaterialPageRoute(builder: (context) => MovieListScreen());
      case RoutesName.favouriteMoviesScreen:
        // final favouriteMovies = setting.arguments as Movies;
        return MaterialPageRoute(builder: (context) => FavouriteMoviesScreen( ));

        default:
          return MaterialPageRoute(builder: (context){
            return Scaffold(
              body: Center(child: Text("No Data Found"),),
            );
          });
    }
  }
}