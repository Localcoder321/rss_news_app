part of 'news_bloc.dart';

abstract class NewsEvent extends Equatable {
  const NewsEvent();

  @override
  List<Object?> get props => [];
}

class LoadNewsEvent extends NewsEvent {}

class AddToFavoritesEvent extends NewsEvent {
  final NewsEntity item;
  const AddToFavoritesEvent(this.item);

  @override
  List<Object?> get props => [item];
}

class RemoveFromFavoritesEvent extends NewsEvent {
  final NewsEntity item;
  const RemoveFromFavoritesEvent(this.item);

  @override
  List<Object?> get props => [item];
}
