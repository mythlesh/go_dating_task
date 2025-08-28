import 'package:flutter/material.dart';
import 'package:go_dating_task/utils/base_components/base_text.dart';
import 'package:go_dating_task/utils/base_functions.dart';

class BaseNoData extends StatelessWidget {
  final String? message;
  final Color? textColor;
  const BaseNoData({super.key, this.message, this.textColor});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 300,
            child: OverflowBox(
              minHeight: 300,
              maxHeight: 300,
              minWidth: 300,
              maxWidth: 300,
            ),
          ),
          buildSizeHeight(40),
          BaseText(
            value: message ?? "No Data Found!",
            fontSize: 16,
            color: textColor ?? Colors.black,
            fontWeight: FontWeight.w700,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
