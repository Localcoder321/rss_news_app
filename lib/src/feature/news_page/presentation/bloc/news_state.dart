part of 'news_bloc.dart';

abstract class NewsState extends Equatable {
  const NewsState();

  @override
  List<Object?> get props => [];
}

class NewsInitial extends NewsState {}

class NewsLoading extends NewsState {}

class NewsLoaded extends NewsState {
  final RssFeedEntity entity;
  final List<NewsEntity> favorites;
  const NewsLoaded({required this.entity, required this.favorites});

  @override
  List<Object?> get props => [entity, favorites];
}

class NewsError extends NewsState {
  final String message;
  const NewsError(this.message);

  @override
  List<Object?> get props => [message];
}
