import 'package:e_commerce_use_clean_architecture/features/products/domain/entities/products_entity.dart';

class ProductModel extends ProductsEntity {
  const ProductModel({
    required super.id,
    required super.price,
    required super.title,
    required super.description,
    required super.category,
    required super.imgUrl,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      price: (json['price'] as num).toDouble(),
      title: json['title'],
      description: json['description'],
      category: json['category'],
      imgUrl: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'price': price,
      'title': title,
      'description': description,
      'category': category,
      'image': imgUrl,
    };
  }
}
