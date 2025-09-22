import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rss_news_app/src/core/constants/app_colors.dart';
import 'package:rss_news_app/src/feature/news_page/domain/entities/news_entity.dart';
import 'package:rss_news_app/src/feature/news_page/presentation/bloc/news_bloc.dart';

class CustomFavoritesIcon extends StatelessWidget {
  final NewsEntity item;
  final bool isFavorite;
  const CustomFavoritesIcon({
    super.key,
    required this.item,
    required this.isFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        if (isFavorite) {
          context.read<NewsBloc>().add(RemoveFromFavoritesEvent(item));
        } else {
          context.read<NewsBloc>().add(AddToFavoritesEvent(item));
        }
      },
      icon: Icon(
        isFavorite ? Icons.star : Icons.star_border_outlined,
        color: AppColors.favorites,
      ),
    );
  }
}
