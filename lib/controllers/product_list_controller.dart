import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:go_dating_task/models/product.dart';
import 'package:go_dating_task/services/db_helper.dart';
import 'package:go_dating_task/utils/get_storage.dart';
import 'package:go_dating_task/utils/storage_keys.dart';

class ProductListController extends GetxController {
  RxList<Product> products = <Product>[].obs;

  @override
  void onInit() {
    super.onInit();
    getProuctList();
  }

  final DatabaseHelper _dbHelper = DatabaseHelper();

  RxString loadingStatus = ''.obs;

  getProuctList() async {
    String? lastSavedTimestamp = BaseStorage.read(
      StorageKeys.lastSavedTimestamp,
    );
    if (kDebugMode) {
      print('lastSavedTimestamp: $lastSavedTimestamp');
    }
    if (lastSavedTimestamp == null ||
        DateTime.parse(
          lastSavedTimestamp,
        ).isBefore(DateTime.now().subtract(const Duration(minutes: 5)))) {
      await generateProducts();
      products.refresh();
    } else {
      loadingStatus.value = 'Fetching from cache...';
      products.value = await _dbHelper.getProducts();
      if (products.isNotEmpty) {
        loadingStatus.value = 'Fetched from cache!';
      }
      await Future.delayed(const Duration(seconds: 2));
      await generateProducts();
      products.refresh();
      if (kDebugMode) {
        print('products: $products');
      }
    }
  }

  List<String> radomProductNames = [
    "Electronics",
    "Clothing",
    "Books",
    "Home & Garden",
    "Sports",
    "Toys",
  ];

  generateProducts() async {
    loadingStatus.value = 'Fetching from network...';
    await Future.delayed(const Duration(seconds: 2));
    final productsList = <Product>[];

    for (int i = 1; i <= 20; i++) {
      int randomNumber = Random().nextInt(radomProductNames.length);
      productsList.add(
        Product(
          id: i,
          name: 'Product $i - ${radomProductNames[randomNumber]}',
          description:
              'This is a sample description for product $i in the ${radomProductNames[randomNumber]} category.',
        ),
      );
    }
    DateTime now = DateTime.now();
    products.value = productsList;
    products.refresh();
    loadingStatus.value = 'Data fetched';
    BaseStorage.write(StorageKeys.lastSavedTimestamp, now.toString());
    _dbHelper.saveProducts(productsList);
    if (kDebugMode) {
      print('products: $products');
    }
  }
}
