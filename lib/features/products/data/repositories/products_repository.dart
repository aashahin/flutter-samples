import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:e_commerce_use_clean_architecture/core/error/failures.dart';

import '../../../../core/api/dio.dart';
import '../models/product_model.dart';

class ProductsRepository {
  Future<Either<Failures, List<ProductModel>>> fetchAllProducts() async {
    try {
      final response = await dio.get('products');
      final products = (response.data as List)
          .map((json) => ProductModel.fromJson(json))
          .toList();
      return Right(products);
    } on DioException catch (e) {
      return Left(
        ServerFailure(e.message ?? ' Failed to fetch products') as Failures,
      );
    }
  }
}
