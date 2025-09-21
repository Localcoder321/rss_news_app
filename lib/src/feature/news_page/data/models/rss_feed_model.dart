import 'package:rss_news_app/src/feature/news_page/data/models/news_model.dart';
import 'package:rss_news_app/src/feature/news_page/domain/entities/rss_feed_entity.dart';
import 'package:xml/xml.dart';

class RssFeedModel extends RssFeedEntity {
  RssFeedModel({
    required super.title,
    required super.link,
    required super.description,
    required super.logoUrl,
    required super.items,
  });

  factory RssFeedModel.fromXml(XmlDocument xml) {
    final channel = xml.findAllElements('channel').first;

    return RssFeedModel(
      title: channel.getElement('title')?.innerText ?? '',
      link: channel.getElement('link')?.innerText ?? '',
      description: channel.getElement('description')?.innerText ?? '',
      logoUrl:
          channel.findAllElements('image').first.getElement('url')?.innerText ??
          '',
      items: channel.findAllElements('item').map((item) {
        return NewsModel.fromXml(item);
      }).toList(),
    );
  }
}
