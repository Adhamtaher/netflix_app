import 'package:equatable/equatable.dart';

abstract class DetailsEvent extends Equatable{
  @override
  List<Object?> get props => [];
}
class FetchDetailsMovies extends DetailsEvent{}