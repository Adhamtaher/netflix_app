import 'package:equatable/equatable.dart';

abstract class PopularEvent extends Equatable{
  @override
  List<Object?> get props => [];
}

class FetchPopularMovies extends PopularEvent{}