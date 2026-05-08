import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../bloc/movies_bloc.dart';


class SearchWidget extends StatelessWidget {
  const SearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: BlocBuilder<MoviesBloc, MoviesState>(
        buildWhen: (current,previous) => current.searchMovies != previous.searchMovies,
        builder: (context, state) {
          return TextFormField(
            onChanged: (value) {
              context.read<MoviesBloc>().add(SearchMoviesEvent(value.toLowerCase()));
            },
            decoration: InputDecoration(
              hintText: 'Search movies...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
        },
      ),
    );
  }
}
