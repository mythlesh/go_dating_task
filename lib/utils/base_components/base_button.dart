import 'package:flutter/material.dart';
import 'package:go_dating_task/utils/base_colors.dart';
import 'package:go_dating_task/utils/base_components/base_text.dart';
import 'package:go_dating_task/utils/base_functions.dart';

class BaseButton extends StatelessWidget {
  final String? title;
  final double? btnHeight, btnWidth;
  final double? borderRadius, fontSize;
  final double? bottomMargin, topMargin, rightMargin, leftMargin;
  final EdgeInsetsGeometry? padding;
  final Color? btnColor, titleColor, borderColor;
  final bool? enableHapticFeedback, hideKeyboard, hideBorder;
  final void Function()? onPressed;
  final Widget? titleWidget;

  const BaseButton({
    super.key,
    this.title,
    this.btnHeight,
    this.btnWidth,
    this.btnColor,
    this.onPressed,
    this.bottomMargin,
    this.topMargin,
    this.rightMargin,
    this.leftMargin,
    this.titleColor,
    this.enableHapticFeedback,
    this.hideKeyboard,
    this.padding,
    this.hideBorder,
    this.borderRadius,
    this.fontSize,
    this.titleWidget,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (enableHapticFeedback ?? true) {
          triggerHapticFeedback();
        }
        if (hideKeyboard ?? true) {
          FocusManager.instance.primaryFocus?.unfocus();
        }
        if (onPressed != null) {
          onPressed!();
        }
      },
      child: Container(
        margin: EdgeInsets.only(
          right: rightMargin ?? 10,
          left: leftMargin ?? 10,
          top: topMargin ?? 0,
          bottom: bottomMargin ?? 0,
        ),
        decoration: BoxDecoration(
          color: btnColor ?? BaseColors.primaryColor,
          border: Border.all(
            color: btnColor != null
                ? hideBorder ?? false
                      ? borderColor ?? BaseColors.textfieldBorderColor
                      : BaseColors.primaryColor
                : Colors.transparent,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(borderRadius ?? 5),
        ),
        padding: padding,
        height: btnHeight ?? 45,
        width: btnWidth ?? double.infinity,
        child: Center(
          child: AbsorbPointer(
            child:
                titleWidget ??
                BaseText(
                  value: title ?? "",
                  color: titleColor ?? BaseColors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: fontSize ?? 16,
                ),
          ),
        ),
      ),
    );
  }
}


   // style: ElevatedButton.styleFrom(
          //   minimumSize: Size(btnWidth ?? double.infinity, btnHeight ?? 60),
          //   backgroundColor: btnColor ?? Colors.transparent,
          //   foregroundColor: btnColor ?? Colors.transparent,
          //   disabledBackgroundColor: btnColor ?? Colors.transparent,
          //   disabledForegroundColor: btnColor ?? Colors.transparent,
          //   elevation: 0,
          //   padding: padding,
          //   shape: RoundedRectangleBorder(
          //     borderRadius: BorderRadius.circular(borderRadius ?? 14),
          //     side:
          //         const BorderSide(color: BaseColors.primaryColorLight, width: 1),
          //   ),
          // ),