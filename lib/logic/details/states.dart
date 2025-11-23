import 'package:equatable/equatable.dart';
import 'package:netflix_app/model/details_model.dart';


abstract class DetailsStates extends Equatable {
  @override
  List<Object?> get props => [];
}

class DetailsInitial extends DetailsStates {}

class DetailsLoading extends DetailsStates {}

class DetailsLoaded extends DetailsStates {
  final MovieDetails details;

  DetailsLoaded({required this.details});

  @override
  List<Object?> get props => [details];
}

class DetailsError extends DetailsStates {
  final String message;

  DetailsError({required this.message});

  @override
  List<Object?> get props => [message];
}
