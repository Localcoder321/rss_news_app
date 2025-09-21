import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rss_news_app/home_page.dart';
import 'package:rss_news_app/src/feature/news_page/data/datasource/rss_remote_datasource.dart';
import 'package:rss_news_app/src/feature/news_page/data/repository/rss_feed_repository_impl.dart';
import 'package:rss_news_app/src/feature/news_page/domain/usecases/get_rss_feed_usecase.dart';
import 'package:rss_news_app/src/feature/news_page/presentation/bloc/news_bloc.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final datasource = RssRemoteDatasourceImpl(dio: Dio());
    final repository = RssFeedRepositoryImpl(remoteDatasource: datasource);
    return BlocProvider(
      create: (context) {
        final bloc = NewsBloc(getFeed: GetRssFeedUsecase(repository));
        bloc.add(LoadNewsEvent());
        return bloc;
      },
      child: MaterialApp(title: 'Rss News App', home: const HomePage()),
    );
  }
}
