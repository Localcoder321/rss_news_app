import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:rss_news_app/src/feature/news_page/domain/entities/news_entity.dart';
import 'package:rss_news_app/src/feature/news_page/domain/entities/rss_feed_entity.dart';
import 'package:rss_news_app/src/feature/news_page/domain/usecases/get_rss_feed_usecase.dart';

part 'news_event.dart';
part 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final GetRssFeedUsecase getFeed;
  final List<NewsEntity> _favorites = [];

  NewsBloc({required this.getFeed}) : super(NewsInitial()) {
    on<LoadNewsEvent>(_onLoadNews);
    on<AddToFavoritesEvent>(_onAddToFavorites);
    on<RemoveFromFavoritesEvent>(_onRemoveFromFavorites);
  }

  Future<void> _onLoadNews(NewsEvent event, Emitter<NewsState> emit) async {
    emit(NewsLoading());
    try {
      final feed = await getFeed();
      emit(NewsLoaded(entity: feed, favorites: List.from(_favorites)));
    } catch (e) {
      emit(NewsError("Error loading in Bloc: ${e.toString()}"));
    }
  }

  void _onAddToFavorites(
    AddToFavoritesEvent event,
    Emitter<NewsState> emit,
  ) async {
    if (!_favorites.contains(event.item)) {
      _favorites.add(event.item);
    }

    if (state is NewsLoaded) {
      emit(
        NewsLoaded(
          entity: (state as NewsLoaded).entity,
          favorites: List.from(_favorites),
        ),
      );
    }
  }

  void _onRemoveFromFavorites(
    RemoveFromFavoritesEvent event,
    Emitter<NewsState> emit,
  ) async {
    if (_favorites.contains(event.item)) {
      _favorites.remove(event.item);
    }
    if (state is NewsLoaded) {
      emit(
        NewsLoaded(
          entity: (state as NewsLoaded).entity,
          favorites: List.from(_favorites),
        ),
      );
    }
  }
}
