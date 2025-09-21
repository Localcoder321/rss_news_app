import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rss_news_app/src/core/utils/date_formatter.dart';
import 'package:rss_news_app/src/feature/news_page/presentation/bloc/news_bloc.dart';
import 'package:rss_news_app/src/feature/news_page/presentation/pages/news_detail_page.dart';
import 'package:rss_news_app/src/feature/news_page/presentation/widgets/custom_app_bar.dart';
import 'package:rss_news_app/src/feature/news_page/presentation/widgets/custom_list_tile.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(),
      body: BlocBuilder<NewsBloc, NewsState>(
        builder: (context, state) {
          if (state is NewsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is NewsLoaded) {
            return ListView.builder(
              padding: EdgeInsets.symmetric(vertical: 16, horizontal: 8),
              itemCount: state.entity.items.length,
              itemBuilder: (context, index) {
                final item = state.entity.items[index];
                final isFavorite = state.favorites.contains(item);

                return CustomListTile(
                  imageUrl: item.imageUrl,
                  title: item.title,
                  subtitle: DateFormatter.format(item.pubDate),
                  icon: IconButton(
                    onPressed: () {
                      if (isFavorite) {
                        context.read<NewsBloc>().add(
                          RemoveFromFavoritesEvent(item),
                        );
                      } else {
                        context.read<NewsBloc>().add(AddToFavoritesEvent(item));
                      }
                    },
                    icon: Icon(
                      isFavorite ? Icons.star : Icons.star_border_outlined,
                      color: Colors.amberAccent,
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => NewsDetailPage(item: item),
                      ),
                    );
                  },
                );
              },
            );
          } else if (state is NewsError) {
            return Center(child: Text("Error: ${state.message}"));
          } else {
            return const SizedBox();
          }
        },
      ),
    );
  }
}
