import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_app/logic/top_rated/events.dart';
import 'package:netflix_app/logic/top_rated/states.dart';
import '../../model/movie_model.dart';

class TopRatedBloc extends Bloc<TopRatedEvents, TopRatedStates>{
  final Dio dio;

  TopRatedBloc(this.dio) : super(TopRatedIntial()){
    on<FetchTopRatedMovies>((event, emit) async{
      emit(TopRatedLoading());
      try{
        final response = await dio.get("https://api.themoviedb.org/3/movie/now_playing?api_key=87903828b97a85b50c60fb3bbd960c55");
        if(response.statusCode == 200){
          final movieResponse = MovieResponse.fromJson(response.data);
          emit(TopRatedLoaded(movieResponse: movieResponse));
        }else{
          emit(TopRatedError(message: 'failed to load data'));
        }
      }catch(e){
        emit(TopRatedError(message: e.toString()));
      }
    });
  }
}