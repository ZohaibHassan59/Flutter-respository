part of 'movies_bloc.dart';

abstract class MoviesEvent extends Equatable {
  const MoviesEvent();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class FetchMoviesList extends MoviesEvent{}

class SearchMoviesEvent extends MoviesEvent{
   final String searchMovies;
   const SearchMoviesEvent(this.searchMovies);
}
class LoadFavouriteMoviesEvent extends MoviesEvent {}
class LoadMoreMoviesEvent extends MoviesEvent {}

class ToggleFavouriteEvent extends MoviesEvent{
final Movies movie;
const ToggleFavouriteEvent({required this.movie});
}
