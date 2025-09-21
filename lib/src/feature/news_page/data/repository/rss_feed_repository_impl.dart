import 'dart:developer';

import 'package:rss_news_app/src/feature/news_page/data/datasource/rss_remote_datasource.dart';
import 'package:rss_news_app/src/feature/news_page/data/models/rss_feed_model.dart';
import 'package:rss_news_app/src/feature/news_page/domain/entities/news_entity.dart';
import 'package:rss_news_app/src/feature/news_page/domain/entities/rss_feed_entity.dart';
import 'package:rss_news_app/src/feature/news_page/domain/repository/rss_feed_repository.dart';

class RssFeedRepositoryImpl implements RssFeedRepository {
  final RssRemoteDatasource remoteDatasource;

  const RssFeedRepositoryImpl({required this.remoteDatasource});

  @override
  Future<RssFeedEntity> getFeed() async {
    final RssFeedModel model = await remoteDatasource.fetchFeed();
    log("Feed fetched: title=${model.title}, items=${model.items.length}");

    return RssFeedEntity(
      title: model.title,
      link: model.link,
      description: model.description,
      logoUrl: model.logoUrl,
      items: model.items.map((item) {
        log("Parsed item: title=${item.title}, imageUrl=${item.imageUrl}");
        return NewsEntity(
          title: item.title,
          description: item.description,
          link: item.link,
          pubDate: item.pubDate,
          imageUrl: item.imageUrl,
        );
      }).toList(),
    );
  }
}
