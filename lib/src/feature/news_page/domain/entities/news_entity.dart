import 'package:equatable/equatable.dart';

class NewsEntity extends Equatable {
  final String title;
  final String description;
  final String link;
  final String? imageUrl;
  final DateTime pubDate;

  const NewsEntity({
    required this.title,
    required this.description,
    required this.link,
    this.imageUrl,
    required this.pubDate,
  });
  
  @override
  List<Object?> get props => [title, description, link, imageUrl, pubDate];
}
