import 'package:equatable/equatable.dart';

class ProductsEntity extends Equatable {
  final int id;
  final double price;
  final String title;
  final String description;
  final String category;
  final String imgUrl;

  const ProductsEntity({
    required this.id,
    required this.price,
    required this.title,
    required this.description,
    required this.category,
    required this.imgUrl,
  });

  @override
  List<Object> get props => [id, price, title, description, category, imgUrl];
}
