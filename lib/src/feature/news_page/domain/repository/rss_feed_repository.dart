import 'package:rss_news_app/src/feature/news_page/domain/entities/rss_feed_entity.dart';

abstract class RssFeedRepository {
  Future<RssFeedEntity> getFeed();
}
