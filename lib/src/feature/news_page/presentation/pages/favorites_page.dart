import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rss_news_app/src/core/constants/app_colors.dart';
import 'package:rss_news_app/src/core/utils/date_formatter.dart';
import 'package:rss_news_app/src/feature/news_page/presentation/bloc/news_bloc.dart';
import 'package:rss_news_app/src/feature/news_page/presentation/pages/news_detail_page.dart';
import 'package:rss_news_app/src/feature/news_page/presentation/widgets/custom_app_bar.dart';
import 'package:rss_news_app/src/feature/news_page/presentation/widgets/custom_favorites_icon.dart';
import 'package:rss_news_app/src/feature/news_page/presentation/widgets/custom_list_tile.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(),
      body: BlocBuilder<NewsBloc, NewsState>(
        builder: (context, state) {
          if (state is NewsLoaded) {
            if (state.favorites.isEmpty) {
              return Center(child: Text("Nothing to show here"));
            }
            return ListView.builder(
              itemCount: state.favorites.length,
              itemBuilder: (context, index) {
                final item = state.favorites[index];
                final isFavorite = state.favorites.contains(item);
                return CustomListTile(
                  title: item.title,
                  subtitle: DateFormatter.format(item.pubDate),
                  imageUrl: item.imageUrl,
                  icon: CustomFavoritesIcon(item: item, isFavorite: isFavorite),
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
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
