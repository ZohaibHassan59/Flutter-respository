import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/models/movies/movies.dart';

import '../../../bloc/movies_bloc.dart';


class SearchedMovieCardWidget extends StatelessWidget {
  Movies filteredMovies;
  VoidCallback onTap;
   SearchedMovieCardWidget({super.key,required this.filteredMovies,required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:onTap,

      child: Card(
        color: Color(0xFFF5F5F5),
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.horizontal(
                left: Radius.circular(16),
              ),
              child: Image.network(
                filteredMovies.image?.medium ?? '',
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
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      filteredMovies.name.toString(),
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
                        Icon(
                          Icons.star,
                          color: Colors.yellow,
                        ),
                        SizedBox(width: 4),
                        Text(
                          "Rating ${filteredMovies.rating!.average}",
                        ),
                      ],
                    ),
                    BlocBuilder<MoviesBloc, MoviesState>(
                      builder: (context, state) {
                        return IconButton(
                          onPressed: () {
                            context.read<MoviesBloc>().add(
                              ToggleFavouriteEvent(movie: filteredMovies),
                            );
                          },
                          icon: Icon(
                            state.favouriteMovies.any(
                                  (fav) => fav.id == filteredMovies.id,
                            )
                                ? Icons.favorite
                                : Icons.favorite_outline,
                            color: state.favouriteMovies.any((fav) => fav.id == filteredMovies.id,) ? Colors.red : Colors.grey,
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
