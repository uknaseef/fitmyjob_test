import 'package:fitmyjob_test/src/product_list/model/product_model.dart';
import 'package:fitmyjob_test/src/product_list/view/search_screen.dart';
import 'package:fitmyjob_test/src/product_list/view/widgets/product_detail_sheet.dart';
import 'package:fitmyjob_test/src/product_list/view/widgets/product_tile.dart';
import 'package:fitmyjob_test/src/product_list/view_model/product_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  late ProductViewModel _productViewModel;

  @override
  void initState() {
    _init();
    super.initState();
  }

  _init() async {
    _productViewModel = ProductViewModel();
    await _productViewModel.fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _productViewModel,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Products"),
          actions: [
            IconButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      SearchScreen(productViewModel: _productViewModel),
                ),
              ),
              icon: Icon(Icons.search),
            ),
          ],
        ),
        body: Selector<ProductViewModel, Tuple2<List<ProductsModel>?, bool>>(
          selector: (_, selector) =>
              Tuple2(selector.products, selector.isProductLoading),
          builder: (context, data, child) {
            return data.item2
                ? Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemBuilder: (context, index) => ProductTile(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) => ProductDetailSheet(
                            productName:
                                data.item1?[index].productName ?? "No Name",
                            description:
                                data.item1?[index].description ??
                                "No Description",
                            price: data.item1?[index].price ?? 0.0,
                            category:
                                data.item1?[index].category ?? "No Category",
                          ),
                        );
                      },
                      productName: data.item1?[index].productName ?? "No Name",
                      description:
                          data.item1?[index].description ?? "No Description",
                      price: data.item1?[index].price ?? 0.0,
                      category: data.item1?[index].category ?? "No Category",
                    ),
                    itemCount: data.item1?.length ?? 0,
                  );
          },
        ),
      ),
    );
  }
}
