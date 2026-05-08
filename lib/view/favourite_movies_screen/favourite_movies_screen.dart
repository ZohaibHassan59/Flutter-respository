import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/bloc/movies_bloc.dart';
import '../../config/routes/routes_name.dart';
import '../movie_list/widget/movie_card_widget.dart';

class FavouriteMoviesScreen extends StatelessWidget {

  const FavouriteMoviesScreen({super.key,});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(title: Text("Favourite Movies Screen",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),),
      body: BlocBuilder<MoviesBloc,MoviesState>(builder: (context,state){
        if(state.favouriteMovies.isEmpty){
          return Center(child: Text("No favourites yet"));
        }else{
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: state.favouriteMovies.length,
                  itemBuilder: (context, index) {

                      final favouriteMovies = state.favouriteMovies[index];
                      return MovieCardWidget(
                        movies: favouriteMovies,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            RoutesName.movieDetailScreen,
                            arguments: favouriteMovies,
                          );
                        },
                      );
                    }



                ),
              ),
            ],
          );
        }
      }),
    );
  }
}
