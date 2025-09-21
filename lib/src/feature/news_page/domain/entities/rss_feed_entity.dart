import 'package:equatable/equatable.dart';
import 'package:rss_news_app/src/feature/news_page/domain/entities/news_entity.dart';

class RssFeedEntity extends Equatable {
  final String title;
  final String link;
  final String description;
  final String logoUrl;
  final List<NewsEntity> items;

  const RssFeedEntity({
    required this.title,
    required this.link,
    required this.description,
    required this.logoUrl,
    required this.items,
  });

  @override
  List<Object?> get props => [title, link, description, logoUrl, items];
}
