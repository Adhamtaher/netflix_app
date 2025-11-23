import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_app/logic/details/events.dart';
import 'package:netflix_app/logic/details/states.dart';
import 'package:netflix_app/model/details_model.dart';

class DetailsBloc extends Bloc<DetailsEvent, DetailsStates>{
  final Dio dio;
  final int movieId;

  DetailsBloc(this.dio, {required this.movieId}) : super(DetailsInitial()){
    on<FetchDetailsMovies>((event, emit) async{
      emit(DetailsLoading());
      try{
        final response = await dio.get("https://api.themoviedb.org/3/movie/${movieId}?api_key=87903828b97a85b50c60fb3bbd960c55");
        if(response.statusCode == 200){
          final details = MovieDetails.fromJson(response.data);
          emit(DetailsLoaded(details: details));
        }else{
          emit(DetailsError(message: 'failed to load data'));
        }
      }catch(e){
        emit(DetailsError(message: e.toString()));
      }
    });
  }
}