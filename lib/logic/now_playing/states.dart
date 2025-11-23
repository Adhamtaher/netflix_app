import 'package:equatable/equatable.dart';
import '../../model/movie_model.dart';

abstract class NowPalyingStates extends Equatable{
  @override
  List<Object?> get props => [];
}

class NowPlayingInitial extends NowPalyingStates{}
class NowPlayingLoading extends NowPalyingStates{}
class NowPlayingLoaded extends NowPalyingStates{
  final MovieResponse movieResponse;

  NowPlayingLoaded({required this.movieResponse});
  @override
  List<Object?> get props => [movieResponse];
}
class NowPlayingError extends NowPalyingStates{
  final String message;

  NowPlayingError({required this.message});
  @override
  List<Object?> get props => [message];
}