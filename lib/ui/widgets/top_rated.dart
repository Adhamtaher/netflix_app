import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_app/logic/top_rated/bloc.dart';
import 'package:netflix_app/logic/top_rated/states.dart';
import '../screens/details_screen.dart';

class TopRated extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TopRatedBloc, TopRatedStates>(
      builder: (context, state) {
        if(state is TopRatedLoading){
          return Center(
            child: CircularProgressIndicator(),
          );
        }else if(state is TopRatedLoaded){
          final movies = state.movieResponse.results;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "  Top rated movies",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Colors.white,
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
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailsScreen(),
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
                  },
                ),
              ),
            ),
          ],
        );
        }else if(state is TopRatedError){
          return Text(state.message);
        }else{
          return SizedBox();
        }
      }
    );
  }
}
