import 'package:equatable/equatable.dart';

abstract class NowPlayingEvent extends Equatable{
  @override
  List<Object?> get props => [];
}

class FetchNowPlayingMovies extends NowPlayingEvent{}