import 'package:dartz/dartz.dart';
import 'package:e_commerce_use_clean_architecture/core/error/failures.dart';
import 'package:e_commerce_use_clean_architecture/features/products/domain/entities/products_entity.dart';
import 'package:e_commerce_use_clean_architecture/features/products/domain/repositores/products_domain_repository.dart';

class GetAllProductsUseCase {
  final ProductsDomainRepository productsDomainRepository;
  GetAllProductsUseCase(this.productsDomainRepository);

  Future<Either<Failures, List<ProductsEntity>>> call() {
    return productsDomainRepository.getAllProducts();
  }
}
