class NewsModel {
  final String? status;
  final int? totalResults;
  final List<Articles> articles;

  NewsModel({
    required this.status,
    required this.totalResults,
    required this.articles,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      status: json['status'],
      totalResults: json['totalResults'],
      articles: json['articles'] != null
          ? (json['articles'] as List).map((i) => Articles.fromJson(i)).toList()
          : [],
    );
  }
}

class Articles {
  final Source? source;
  final String? author;
  final String? title;
  final String? description;

  Articles({
    required this.source,
    required this.author,
    required this.title,
    required this.description,
  });

  factory Articles.fromJson(Map<String, dynamic> json) {
    return Articles(
      source: json['source'] != null ? Source.fromJson(json['source']) : null,
      author: json['author'],
      title: json['title'],
      description: json['description'],
    );
  }
}

class Source {
  final String? id;
  final String? name;

  Source({this.id, required this.name});

  factory Source.fromJson(Map<String, dynamic> json) {
    return Source(name: json['name'], id: json['id']?.toString());
  }
}
