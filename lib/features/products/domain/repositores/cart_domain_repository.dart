import 'package:e_commerce_use_clean_architecture/features/products/domain/entities/cart_entity.dart';
import 'package:e_commerce_use_clean_architecture/features/products/domain/entities/products_entity.dart';

abstract class CartDomainRepository {
  List<ItemCartEntity> getCart();

  void updateCart(int id, int quantity);

  void addToCart(ProductsEntity product);

  void deleteFromCart(int id);
}
