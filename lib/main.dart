import 'package:flutter/material.dart';
import 'package:movie_app/bloc/movies_bloc.dart';
import 'package:movie_app/bloc/theme_cubit/theme_cubit.dart';
import 'package:movie_app/config/routes/routes.dart';
import 'package:movie_app/config/routes/routes_name.dart';
import 'package:movie_app/repository/movies/movies_http_api_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'package:movie_app/repository/movies/movies_repository.dart';
import 'package:movie_app/services/movies_storage/movies_store.dart';

GetIt getIt = GetIt.instance;

void main() {
  serviceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              MoviesBloc(moviesRepository: getIt(), moviesStore: getIt()),
        ),
        BlocProvider(
          create: (context) => ThemeCubit(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(

        builder: (context, state) {
          return MaterialApp(
            title: 'Flutter Demo',
            debugShowCheckedModeBanner: false,
            themeMode: state,
            theme: ThemeData(
            brightness: Brightness.light,
              colorScheme: .fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
            ),
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple,brightness: Brightness.dark,),
              useMaterial3: true,
            ),
            initialRoute: RoutesName.splashScreen,
            onGenerateRoute: Routes.generateRoutes,
          );
        },
      ),
    );
  }


}

void serviceLocator() {
  getIt.registerLazySingleton<MoviesRepository>(() =>
      MoviesHttpApiRepository());
  getIt.registerLazySingleton<MoviesStore>(() => MoviesStore());
}

