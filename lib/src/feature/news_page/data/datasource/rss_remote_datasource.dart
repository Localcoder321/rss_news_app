import 'package:dio/dio.dart';
import 'package:rss_news_app/src/feature/news_page/data/models/rss_feed_model.dart';
import 'package:xml/xml.dart';

abstract class RssRemoteDatasource {
  Future<RssFeedModel> fetchFeed();
}

class RssRemoteDatasourceImpl extends RssRemoteDatasource {
  final Dio dio;
  static const String resUrl = "https://rss.stopgame.ru/rss_news.xml";

  RssRemoteDatasourceImpl({required this.dio});

  @override
  Future<RssFeedModel> fetchFeed() async {
    final response = await dio.get(resUrl);

    if (response.statusCode == 200) {
      final document = XmlDocument.parse(response.data);
      return RssFeedModel.fromXml(document);
    } else {
      throw Exception("Failed to load data, status: ${response.statusCode}");
    }
  }
}
