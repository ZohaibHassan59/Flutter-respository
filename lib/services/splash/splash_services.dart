
import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:movie_app/config/routes/routes_name.dart';

class SplashServices {
  void initialScreen(BuildContext context){
    Timer(Duration(seconds: 3), ()=> Navigator.pushNamedAndRemoveUntil(context, RoutesName.movieListScreen, (route) => false));
  }
}