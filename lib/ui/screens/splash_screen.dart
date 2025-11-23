import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_app/UI/Screens/home_screen.dart';
import 'package:netflix_app/logic/now_playing/bloc.dart';
import 'package:netflix_app/logic/now_playing/events.dart';
import 'package:netflix_app/logic/popular/bloc.dart';
import 'package:netflix_app/logic/popular/events.dart';
import 'package:netflix_app/logic/top_rated/bloc.dart';
import 'package:netflix_app/logic/top_rated/events.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.push(context, MaterialPageRoute(builder: (_) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => NowPlayingBloc(Dio())..add(FetchNowPlayingMovies())),
            BlocProvider(create: (_) => PopularBloc(Dio())..add(FetchPopularMovies())),
            BlocProvider(create: (_) => TopRatedBloc(Dio())..add(FetchTopRatedMovies())),
          ],
      child: HomeScreen())));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(child: Image.asset("assets/logo.png")),
    );
  }
}
