import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/bloc/movies_bloc.dart';
import 'package:movie_app/config/routes/routes_name.dart';
import 'package:movie_app/utils/flush_bar_helper.dart';
import 'package:movie_app/view/movie_list/widget/movie_card_widget.dart';
import 'package:movie_app/view/movie_list/widget/search_widget.dart';
import 'package:movie_app/view/movie_list/widget/searched_movie_card_widget.dart';
import 'package:movie_app/view/movie_list/widget/shimmer_widget.dart';
import '../../bloc/theme_cubit/theme_cubit.dart';
import '../../utils/enums.dart';

class MovieListScreen extends StatefulWidget {
  const MovieListScreen({super.key});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  FlushBarHelper helper = FlushBarHelper();
  ScrollController controller = ScrollController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<MoviesBloc>().add(FetchMoviesList());
    context.read<MoviesBloc>().add(LoadFavouriteMoviesEvent());

    controller.addListener(() {
      if (controller.position.pixels >=
          controller.position.maxScrollExtent - 200) {
        context.read<MoviesBloc>().add(LoadMoreMoviesEvent());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('build');
    return Scaffold(
      backgroundColor: Color(0xFFF2F3F7),
      appBar: AppBar(
        actions: [
          IconButton(
            icon: Icon(
              context.watch<ThemeCubit>().state == ThemeMode.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () {
              context.read<ThemeCubit>().toggleTheme();
            },
          ),
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, RoutesName.favouriteMoviesScreen);
            },
            icon: Icon(Icons.favorite_outline),
          ),
          SizedBox(width: 10),
        ],
        title: Text(
          "Movies List",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: BlocListener<MoviesBloc, MoviesState>(
        listener: (context, state) {
          if (state.movies.status == Status.error) {
            helper.flushBarErrorMessage(
              context,
              state.movies.message ?? "Something went wrong",
            );
          }
        },
        child: BlocBuilder<MoviesBloc, MoviesState>(
          buildWhen: (current, previous) =>
              current.movies.status != previous.movies.status ||
              current.isLoadingMore != previous.isLoadingMore ||
              current.searchMovies.length != previous.searchMovies.length ||
              current.movies.data?.length != previous.movies.data?.length,
          builder: (context, state) {
            if (state.movies.status == Status.loading) {
              return ShimmerWidget();
            }
            if (state.movies.status == Status.completed) {
              return Column(
                children: [
                  SearchWidget(),
                  Expanded(
                    child: ListView.builder(
                      controller: controller,
                      itemCount: state.searchMovies.isEmpty
                          ? state.movies.data!.length + (state.isLoadingMore? 1:0)
                          : state.searchMovies.length,
                      itemBuilder: (context, index) {
                        if (state.searchMovies.isEmpty) {
                          if (index == state.movies.data!.length) {
                            if (state.isLoadingMore) {
                              return const Padding(
                                padding: EdgeInsets.all(16),
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }
                            if (!state.hasMore) {
                              return Padding(
                                padding: EdgeInsets.all(16),
                                child: Text(
                                  "No more movies",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: Colors.grey),
                                ),
                              );
                            }
                          }

                          final movies = state.movies.data![index];
                          return MovieCardWidget(
                            movies: movies,
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                RoutesName.movieDetailScreen,
                                arguments: movies,
                              );
                            },
                          );
                        }
                        if (state.searchMovies.isNotEmpty) {
                          final filteredMovies = state.searchMovies[index];
                          return SearchedMovieCardWidget(
                            filteredMovies: filteredMovies,
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                RoutesName.movieDetailScreen,
                                arguments: filteredMovies,
                              );
                            },
                          );
                        }
                        return SizedBox();
                      },
                    ),
                  ),
                ],
              );
            }
            return SizedBox();
          },
        ),
      ),
    );
  }
}
