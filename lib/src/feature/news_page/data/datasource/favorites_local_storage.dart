import 'package:hive/hive.dart';
import 'package:rss_news_app/src/feature/news_page/domain/entities/news_entity.dart';

class FavoritesLocalStorage {
  static final _box = Hive.box('favorites');

  static void addFavorite(NewsEntity news) {
    _box.put(news.link, {
      'title': news.title,
      'description': news.description,
      'link': news.link,
      'imageUrl': news.imageUrl,
      'pubDate': news.pubDate.toIso8601String(),
    });
  }

  static void removeFromFavorites(String link) {
    _box.delete(link);
  }

  static List<NewsEntity> getFavorites() {
    return _box.values.map((item) {
      final map = item as Map;
      return NewsEntity(
        title: map['title'],
        description: map['description'],
        link: map['link'],
        pubDate: DateTime.parse(map['pubDate']),
        imageUrl: map['imageUrl'],
      );
    }).toList();
  }

  static bool isFavorite(String link) {
    return _box.containsKey(link);
  }
}
