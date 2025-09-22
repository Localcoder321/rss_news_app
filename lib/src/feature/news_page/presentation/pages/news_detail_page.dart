import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rss_news_app/src/core/constants/app_colors.dart';
import 'package:rss_news_app/src/core/utils/date_formatter.dart';
import 'package:rss_news_app/src/core/utils/url_launcher.dart';
import 'package:rss_news_app/src/feature/news_page/domain/entities/news_entity.dart';
import 'package:rss_news_app/src/feature/news_page/presentation/bloc/news_bloc.dart';
import 'package:rss_news_app/src/feature/news_page/presentation/widgets/custom_favorites_icon.dart';

class NewsDetailPage extends StatelessWidget {
  final NewsEntity item;
  const NewsDetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 4,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: AppColors.black),
        ),
        centerTitle: true,
        title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          BlocBuilder<NewsBloc, NewsState>(
            builder: (context, state) {
              bool isFavorite = false;
              if (state is NewsLoaded) {
                isFavorite = state.favorites.contains(item);
              }
              return CustomFavoritesIcon(item: item, isFavorite: isFavorite);
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (item.imageUrl != null) ...[
                Align(
                  alignment: Alignment.center,
                  child: Image.network(
                    item.imageUrl!,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 16),
              ],
              Text("Title: ${item.title}", style: TextStyle(fontSize: 14)),
              const SizedBox(height: 24),
              Text("Published date: ${DateFormatter.format(item.pubDate)}"),
              const SizedBox(height: 24),
              Text("Description: \n${item.description}"),
              const SizedBox(height: 24),
              RichText(
                text: TextSpan(
                  text: "Here is the ",
                  style: TextStyle(color: AppColors.black),
                  children: [
                    TextSpan(
                      text: "link",
                      style: TextStyle(
                        color: AppColors.blue,
                        decoration: TextDecoration.underline,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          urlLauncher(item.link);
                        },
                    ),
                    TextSpan(text: " to read full article!"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
