import 'package:rss_news_app/src/feature/news_page/domain/entities/news_entity.dart';
import 'package:xml/xml.dart';

class NewsModel extends NewsEntity {
  NewsModel({
    required super.title,
    required super.description,
    required super.link,
    super.imageUrl,
    required super.pubDate,
  });

  factory NewsModel.fromXml(XmlElement item) {
    return NewsModel(
      title: item.getElement('title')?.innerText ?? '',
      description: item.getElement('description')?.innerText ?? '',
      link: item.getElement('link')?.innerText ?? '',
      imageUrl: item.getElement('enclosure')?.getAttribute('url'),
      pubDate: DateTime.parse(
        item.getElement('pubDate')?.innerText ?? DateTime.now().toString(),
      ),
    );
  }
}
