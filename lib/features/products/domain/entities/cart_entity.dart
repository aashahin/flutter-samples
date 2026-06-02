import 'package:e_commerce_use_clean_architecture/features/products/domain/entities/products_entity.dart';

class ItemCartEntity {
  final int id;
  final int quantity;
  final ProductsEntity product;
  const ItemCartEntity({
    required this.id,
    required this.product,
    required this.quantity,
  });
}
