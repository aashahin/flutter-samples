import 'package:dartz/dartz.dart';
import 'package:e_commerce_use_clean_architecture/core/error/failures.dart';
import 'package:e_commerce_use_clean_architecture/features/products/domain/entities/products_entity.dart';

abstract class ProductsDomainRepository {
  Future<Either<Failures,List<ProductsEntity>>> getAllProducts();
}
