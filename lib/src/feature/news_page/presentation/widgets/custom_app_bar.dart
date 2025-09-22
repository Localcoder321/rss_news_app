import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rss_news_app/src/core/constants/app_colors.dart';
import 'package:rss_news_app/src/feature/news_page/presentation/bloc/news_bloc.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 4,
      backgroundColor: AppColors.background,
      centerTitle: true,
      title: BlocBuilder<NewsBloc, NewsState>(
        builder: (context, state) {
          if (state is NewsLoaded && state.entity.logoUrl.isNotEmpty) {
            return Image.network(
              state.entity.logoUrl,
              height: 40,
              errorBuilder: (_, __, ___) => const Text("Stop-Game"),
            );
          }
          return const Text("Stop-Game");
        },
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
