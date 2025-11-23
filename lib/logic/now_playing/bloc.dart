import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_app/logic/now_playing/events.dart';
import 'package:netflix_app/logic/now_playing/states.dart';
import 'package:netflix_app/model/movie_model.dart';

class NowPlayingBloc extends Bloc<NowPlayingEvent, NowPalyingStates>{
  final Dio dio;

  NowPlayingBloc(this.dio) : super(NowPlayingInitial()){
    on<FetchNowPlayingMovies>((event, emit) async{
      emit(NowPlayingLoading());
      try{
        final response = await dio.get("https://api.themoviedb.org/3/movie/now_playing?api_key=87903828b97a85b50c60fb3bbd960c55");
        if(response.statusCode == 200){
          final movieResponse = MovieResponse.fromJson(response.data);
          emit(NowPlayingLoaded(movieResponse: movieResponse));
        }else{
          emit(NowPlayingError(message: 'failed to load data'));
        }
      }catch(e){
        emit(NowPlayingError(message: e.toString()));
      }
    });
  }
}