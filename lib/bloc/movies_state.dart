part of 'movies_bloc.dart';

class MoviesState extends Equatable {
  final MovieApiResponse<Movies> movies;
  final List<Movies> searchMovies;
  final List<Movies> favouriteMovies;


  final int page;
  final bool isLoadingMore;
  final bool hasMore;
  const MoviesState({ required this.movies, required this.searchMovies,required this.favouriteMovies,this.page = 1,this.hasMore=true,this.isLoadingMore=false});

  MoviesState copyWith({
    MovieApiResponse<Movies>? movies,
     List<Movies>? searchMovies,
    List<Movies>? favouriteMovies,
    int? page,
    bool? isLoadingMore,
    bool? hasMore
  }) {
    return MoviesState(
      movies: movies ?? this.movies,
      searchMovies: searchMovies ?? this.searchMovies,
      favouriteMovies: favouriteMovies ?? this.favouriteMovies,
      page: page ?? this.page,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,

    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [movies,searchMovies,favouriteMovies,page,isLoadingMore,hasMore];
}
