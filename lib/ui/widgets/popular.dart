import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_app/logic/details/bloc.dart';
import 'package:netflix_app/logic/popular/bloc.dart';
import 'package:netflix_app/logic/popular/states.dart';
import 'package:netflix_app/model/movie_model.dart';
import 'package:netflix_app/ui/screens/details_screen.dart';

import '../../logic/details/events.dart';

class Popular extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PopularBloc, PopularStates>(
      builder: (context, state) {
        if(state is PopularLoading){
          return Center(
            child: CircularProgressIndicator(),
          );
        }else if(state is PopularLoaded){
          final movies = state.movieResponse.results;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "  Popular on netflix",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Colors.white
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: MediaQuery.of(context).size.height/4,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: movies.length,
                  itemBuilder: (BuildContext context, int index) {
                    final poster = movies[index].posterPath;
                    final selectedId = movies[index].id;
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BlocProvider(
                              create: (_) => DetailsBloc(Dio(), movieId: selectedId)..add(FetchDetailsMovies()),
                              child: DetailsScreen(),
                            ),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(5),
                          child: Image.network(
                            "https://image.tmdb.org/t/p/w500${poster}",
                            height: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    );
                  }
                ),
              ),
            ),
          ],
        );
        }else if(state is PopularError){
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
