import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_app/logic/now_playing/bloc.dart';
import 'package:netflix_app/logic/now_playing/states.dart';

class NowPlaying extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NowPlayingBloc, NowPalyingStates>(
      builder: (context, state) {
        if(state is NowPlayingLoading){
          return Center(
            child: CircularProgressIndicator(),
          );
        }else if(state is NowPlayingLoaded){
          final movies = state.movieResponse.results;
          return CarouselSlider(
            options: CarouselOptions(
              height: MediaQuery.of(context).size.height/3,
              autoPlay: true,
              viewportFraction: 1,
            ),
            items: movies.map((movie) {
              return Stack(
                children: [
                  Image.network(
                    "https://image.tmdb.org/t/p/w500${movie.backdropPath}",
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    left: MediaQuery.of(context).size.width * 0.325,
                    bottom: MediaQuery.of(context).size.height * 0.015,
                    child: Row(
                      children: [
                        Container(
                          width: 15,
                          height: 15,
                          decoration: BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Now playing",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w300,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }).toList(),
          );
        }else if(state is NowPlayingError){
          return Center(
            child: Text(state.message),
          );
        }else{
          return SizedBox();
        }
      }
    );
  }
}
