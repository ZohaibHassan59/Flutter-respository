import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:movie_app/data/response/movie_api_response.dart';
import 'package:movie_app/models/movies/movies.dart';
import 'package:movie_app/repository/movies/movies_repository.dart';
import 'package:movie_app/services/movies_storage/movies_store.dart';


part 'movies_event.dart';
part 'movies_state.dart';

class MoviesBloc extends Bloc<MoviesEvent, MoviesState> {
  MoviesRepository moviesRepository;
  final MoviesStore moviesStore;

  MoviesBloc({required this.moviesRepository, required this.moviesStore})
    : super(
        MoviesState(
          movies: MovieApiResponse.loading(),
          searchMovies: [],
          favouriteMovies: [],
        ),
      ) {
    on<FetchMoviesList>(fetchMoviesList);
    on<SearchMoviesEvent>(searchMovies);
    on<ToggleFavouriteEvent>(toggleFavourite);
    on<LoadFavouriteMoviesEvent>(loadFavouriteMovies);
    on<LoadMoreMoviesEvent>(loadMoreMovies);
  }

  Future<void> fetchMoviesList(
    FetchMoviesList event,
    Emitter<MoviesState> emit,
  ) async {
    emit(state.copyWith(movies: MovieApiResponse.loading(),page: 1,hasMore: true,));

    await moviesRepository
        .fetchMoviesData(page: 1)
        .then((value) {
          emit(state.copyWith(movies: MovieApiResponse.completed(value)));
        })
        .onError((error, stackTrace) {
          emit(
            state.copyWith(movies: MovieApiResponse.error(error.toString())),
          );
        });
  }

  void searchMovies(SearchMoviesEvent event, Emitter<MoviesState> emit) {
    if (event.searchMovies.isEmpty) {
      emit(state.copyWith(searchMovies: []));
    }if(event.searchMovies.isNotEmpty ) {
      final filtered = state.movies.data!
          .where(
            (movie) => movie.name!.toLowerCase().contains(event.searchMovies),
      )
          .toList();
      emit(state.copyWith(searchMovies: filtered));

    }

  }

  Future<void> toggleFavourite(
    ToggleFavouriteEvent event,
    Emitter<MoviesState> emit,
  ) async {
    // MoviesStore moviesStore = MoviesStore();
    final List<Movies> updatedFavourite = List.from(state.favouriteMovies);

    final isAlreadyFavourite = updatedFavourite.any(
      (movie) => movie.id == event.movie.id,
    );
    if (isAlreadyFavourite) {
      updatedFavourite.removeWhere((movie) => movie.id == event.movie.id);
    } else {
      updatedFavourite.add(event.movie);
    }
    emit(state.copyWith(favouriteMovies: updatedFavourite));
    // local storage
    await moviesStore.saveFavouriteMovies(updatedFavourite);
    debugPrint('Saved favourites: ${state.favouriteMovies.length}');

  }

  Future<void> loadFavouriteMovies(
    LoadFavouriteMoviesEvent event,
    Emitter<MoviesState> emit,
  ) async {
    final favourites = await moviesStore.loadFavouriteMovies();
    debugPrint('Loaded favourites: ${favourites.length}');
    emit(state.copyWith(favouriteMovies: favourites));
  }

  Future<void> loadMoreMovies(LoadMoreMoviesEvent event,Emitter<MoviesState> emit)async{
    try{
      if(state.isLoadingMore || !state.hasMore) return;
      emit(state.copyWith(isLoadingMore: true));
      final nextPage = state.page + 1;
      final newMovies = await moviesRepository.fetchMoviesData(page: nextPage);

      if(newMovies.isEmpty){
        emit(state.copyWith(isLoadingMore: false,hasMore: false));
        return;
      }

      final allMovies = [
        ...state.movies.data!,
        ...newMovies
      ];
      emit(state.copyWith(movies: MovieApiResponse.completed(allMovies),page: nextPage,isLoadingMore: false,hasMore: newMovies.isNotEmpty));
    }catch(e){
      emit(state.copyWith(isLoadingMore: false));
    }

  }
}
