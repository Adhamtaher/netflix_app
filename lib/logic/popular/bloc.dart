import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_app/logic/popular/events.dart';
import 'package:netflix_app/logic/popular/states.dart';
import '../../model/movie_model.dart';

class PopularBloc extends Bloc<PopularEvent, PopularStates>{
  final Dio dio;

  PopularBloc(this.dio) : super(PopularInitial()){
    on<FetchPopularMovies>((event, emit) async{
      emit(PopularLoading());
      try{
        final response = await dio.get("https://api.themoviedb.org/3/movie/now_playing?api_key=87903828b97a85b50c60fb3bbd960c55");
        if(response.statusCode == 200){
          final movieResponse = MovieResponse.fromJson(response.data);
          emit(PopularLoaded(movieResponse: movieResponse));
        }else{
          emit(PopularError(message: 'failed to load data'));
        }
      }catch(e){
        emit(PopularError(message: e.toString()));
      }

    }
    );
  }
}