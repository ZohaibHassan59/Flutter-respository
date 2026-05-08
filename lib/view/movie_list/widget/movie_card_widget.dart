import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/bloc/movies_bloc.dart';
import 'package:movie_app/models/movies/movies.dart';


class MovieCardWidget extends StatelessWidget {
  Movies movies;
  VoidCallback onTap;

  MovieCardWidget({super.key, required this.movies, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      //     (){
      //   Navigator.pushNamed(context, RoutesName.movieDetailScreen,arguments: movies);
      // },
      child: Card(
        color: Color(0xFFF5F5F5),
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.horizontal(left: Radius.circular(16)),
              child: Image.network(
                movies.image?.medium ?? '',
                height: 160,
                width: 150,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      movies.name.toString(),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.yellow),
                        SizedBox(width: 4),
                        Text("Rating ${movies.rating!.average}"),
                      ],
                    ),
                    BlocBuilder<MoviesBloc, MoviesState>(
                      builder: (context, state) {
                        return IconButton(
                          onPressed: () {
                            context.read<MoviesBloc>().add(
                              ToggleFavouriteEvent(movie: movies),
                            );
                          },
                          icon: Icon(
                            state.favouriteMovies.any(
                                  (fav) => fav.id == movies.id,
                                )
                                ? Icons.favorite
                                : Icons.favorite_outline,
                            color: state.favouriteMovies.any((fav) => fav.id == movies.id,) ? Colors.red : Colors.grey,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
