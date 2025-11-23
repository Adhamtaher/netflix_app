import 'package:equatable/equatable.dart';
import 'package:netflix_app/model/movie_model.dart';

abstract class TopRatedStates extends Equatable{
  @override
  List<Object?> get props => [];
}

class TopRatedIntial extends TopRatedStates{}
class TopRatedLoading extends TopRatedStates{}
class TopRatedLoaded extends TopRatedStates{
  final MovieResponse movieResponse;

  TopRatedLoaded({required this.movieResponse});
  @override
  List<Object?> get props => [movieResponse];
}
class TopRatedError extends TopRatedStates{
  final String message;

  TopRatedError({required this.message});
  @override
  List<Object?> get props => [message];
}