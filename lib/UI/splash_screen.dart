import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_dating_task/UI/products_list_screen.dart';
import 'package:go_dating_task/utils/base_colors.dart';
import 'package:go_dating_task/utils/base_components/animated_column.dart';
import 'package:go_dating_task/utils/base_components/base_text.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Future.delayed(Duration(seconds: 3), () {
        Get.offAll(() => const ProductsListScreen());
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BaseColors.white,
      body: Center(
        child: AnimatedColumn(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Icon(
                Icons.shopping_bag,
                size: 60,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 30),
            BaseText(
              value: 'Go Dating Task',
              color: BaseColors.primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 24,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
