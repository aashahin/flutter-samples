import 'package:equatable/equatable.dart';
import 'package:news_v3/models/news_model.dart';

sealed class NewsState extends Equatable {
  const NewsState();

  @override
  List<Object> get props => [];
}

class NewsInitial extends NewsState {}

class NewsLoading extends NewsState {}

class NewsLoaded extends NewsState {
  final List<Articles> articles;

  const NewsLoaded(this.articles);

  @override
  List<Object> get props => [articles];
}

class NewsError extends NewsState {
  final String errMsg;

  const NewsError(this.errMsg);

  @override
  List<Object> get props => [errMsg];
}

class NewsPaginationLoading extends NewsState {
  final List<Articles> articles;

  const NewsPaginationLoading(this.articles);

  @override
  List<Object> get props => [articles];
}
