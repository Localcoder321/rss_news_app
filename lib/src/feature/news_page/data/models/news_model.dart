import 'package:intl/intl.dart';
import 'package:rss_news_app/src/feature/news_page/domain/entities/news_entity.dart';
import 'package:xml/xml.dart';

class NewsModel extends NewsEntity {
  const NewsModel({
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
      pubDate: _parseDate(item.getElement('pubDate')?.innerText ?? ""),
    );
  }
  static DateTime _parseDate(String raw) {
    try {
      final format = DateFormat("EEE, dd MMM yyyy HH:mm:ss Z", "en_US");
      return format.parseUtc(raw);
    } catch (e) {
      return DateTime.now();
    }
  }
}
