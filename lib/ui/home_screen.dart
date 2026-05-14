import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_v3/bloc/news_cubit.dart';
import 'package:news_v3/bloc/news_state.dart';
import 'package:news_v3/models/news_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'News App',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<NewsCubit, NewsState>(
        builder: (context, state) {
          if (state is NewsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is NewsError) {
            print(state.errMsg);
            return Center(child: Text('Error: ${state.errMsg}'));
          } else if (state is NewsLoaded || state is NewsPaginationLoading) {
            final List<Articles> newses = state is NewsLoaded
                ? (state as NewsLoaded).articles
                : (state as NewsPaginationLoading).articles;
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: newses.length,
                    itemBuilder: (context, index) {
                      final article = newses[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(10),

                          leading: article.urlToImage != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: CachedNetworkImage(
                                    imageUrl: article.urlToImage!,
                                    width: 70,
                                    height: 70,
                                    fit: BoxFit.cover,
                                    placeholder: (context, url) => Container(
                                      width: 70,
                                      height: 70,
                                      color: Colors.grey[200],
                                      child: const Center(
                                        child: CircularProgressIndicator(strokeWidth: 2),
                                      ),
                                    ),
                                    errorWidget: (context, url, error) => Container(
                                      width: 70,
                                      height: 70,
                                      color: Colors.grey[300],
                                      child: const Icon(Icons.broken_image, color: Colors.grey),
                                    ),
                                  ),
                                )
                              : const Icon(Icons.image),

                          title: Text(
                            article.title ?? 'No title',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),

                          subtitle: Text(
                            article.description ?? 'No description',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),

                          onTap: () {
                            print(article.url);
                          },
                        ),
                      );
                    },
                  ),
                ),
                if (state is NewsPaginationLoading)
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: CircularProgressIndicator(),
                  )
                else
                  TextButton(
                    onPressed: () {
                      context.read<NewsCubit>().fetchAllNews(limit: newses.length + 10);
                    },
                    child: const Text('Load More'),
                  )
              ],
            );
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
