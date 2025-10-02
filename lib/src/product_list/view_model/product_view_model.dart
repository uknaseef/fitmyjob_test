import 'package:fitmyjob_test/src/product_list/model/product_model.dart';
import 'package:flutter/material.dart';
import '../../../data/network/network_service.dart';
import '../../../res/constants/app_constants.dart';

class ProductViewModel extends ChangeNotifier {
  List<ProductsModel>? products;
  bool isProductLoading = false;
  NetworkServices networkServices = NetworkServices();

  Future<void> fetchProducts() async {
    isLoading(true);
    try {
      final response = await networkServices.getRequest(
        endPoint: AppConstants.productsEndpoint,
      );
      products = (response.data as List)
          .map((product) => ProductsModel.fromJson(product))
          .toList();
      isLoading(false);
      debugPrint("res = $response");
    } catch (e) {
      isLoading(false);
      debugPrint("error = $e");
    }
  }

  searchProduct(String query) {
    if (query.isEmpty) {
      fetchProducts();
    } else {
      final filteredProducts = products
          ?.where(
            (product) =>
                product.productName!.toLowerCase().contains(
                  query.toLowerCase(),
                ) ||
                product.description!.toLowerCase().contains(
                  query.toLowerCase(),
                ),
          )
          .toList();
      products = filteredProducts;
      notifyListeners();
    }
  }

  void isLoading(bool value) {
    isProductLoading = value;
    notifyListeners();
  }
}
