import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_dating_task/controllers/product_list_controller.dart';
import 'package:go_dating_task/models/product.dart';
import 'package:go_dating_task/utils/base_colors.dart';
import 'package:go_dating_task/utils/base_components/animated_column.dart';
import 'package:go_dating_task/utils/base_components/animated_list_builder.dart';
import 'package:go_dating_task/utils/base_components/base_button.dart';
import 'package:go_dating_task/utils/base_components/base_no_data.dart';
import 'package:go_dating_task/utils/base_components/base_text.dart';
import 'package:go_dating_task/utils/base_functions.dart';

class ProductsListScreen extends StatefulWidget {
  const ProductsListScreen({super.key});

  @override
  State<ProductsListScreen> createState() => _ProductsListScreenState();
}

class _ProductsListScreenState extends State<ProductsListScreen> {
  ProductListController controller = Get.put(ProductListController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BaseColors.white,
      appBar: AppBar(
        title: BaseText(
          value: "Products List",
          fontSize: 20,
          fontWeight: FontWeight.w800,
        ),
        backgroundColor: BaseColors.white,
      ),
      bottomSheet: BottomSheet(
        onClosing: () {},
        builder: (context) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 15,
                      offset: Offset(0, -5),
                    ),
                  ],
                ),
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 25),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Obx(
                      () => BaseText(
                        value: controller.loadingStatus.value,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        bottomMargin: 15,
                      ),
                    ),
                    BaseButton(
                      title: "Refresh",
                      onPressed: () {
                        if (controller.loadingStatus.value !=
                            "Fetching from network...") {
                          controller.generateProducts();
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          );
        },
        enableDrag: false,
      ),
      body: SingleChildScrollView(
        child: AnimatedColumn(
          children: [
            Obx(() {
              if (controller.products.isEmpty) {
                return BaseNoData(message: "No Data Found");
              }
              return ListView.builder(
                itemCount: controller.products.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) => AnimatedListBuilder(
                  index: index,
                  milliseconds: 300,
                  child: buildProductCard(controller.products[index]),
                ),
              );
            }),
            buildSizeHeight(100),
          ],
        ),
      ),
    );
  }

  Widget buildProductCard(Product product) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      margin: const EdgeInsets.only(bottom: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        product.name ?? "",
                        style: Theme.of(Get.context!).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  product.description ?? "",
                  style: Theme.of(
                    Get.context!,
                  ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
