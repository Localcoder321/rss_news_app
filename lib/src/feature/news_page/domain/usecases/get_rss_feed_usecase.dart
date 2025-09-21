import 'package:rss_news_app/src/feature/news_page/domain/entities/rss_feed_entity.dart';
import 'package:rss_news_app/src/feature/news_page/domain/repository/rss_feed_repository.dart';

class GetRssFeedUsecase {
  final RssFeedRepository repository;
  GetRssFeedUsecase(this.repository);

  Future<RssFeedEntity> call() {
    return repository.getFeed();
  }
}
