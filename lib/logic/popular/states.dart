import 'package:equatable/equatable.dart';
import '../../model/movie_model.dart';

abstract class PopularStates extends Equatable{
  @override
  List<Object?> get props => [];
}

class PopularInitial extends PopularStates{}
class PopularLoading extends PopularStates{}
class PopularLoaded extends PopularStates{
  final MovieResponse movieResponse;

  PopularLoaded({required this.movieResponse});
  @override
  List<Object?> get props => [movieResponse];
}
class PopularError extends PopularStates{
  final String message;

  PopularError({required this.message});
  @override
  List<Object?> get props => [message];
}