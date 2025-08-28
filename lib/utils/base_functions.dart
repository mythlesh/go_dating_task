// ignore_for_file: non_constant_identifier_names

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:go_dating_task/UI/splash_screen.dart';
import 'package:go_dating_task/utils/base_colors.dart';
import 'package:go_dating_task/utils/base_components/base_shimmer.dart';
import 'package:go_dating_task/utils/base_components/base_text.dart';
import 'package:go_dating_task/utils/base_variables.dart';
import 'package:go_dating_task/utils/get_storage.dart';
import 'package:loader_overlay/loader_overlay.dart';

triggerHapticFeedback() {
  HapticFeedback.lightImpact();
}

String formatBackendDate(String dateString, {bool? getDayFirst}) {
  if (dateString.isNotEmpty && dateString != "null") {
    DateTime date = DateTime.parse(dateString);
    String day = date.day.toString().padLeft(2, '0');
    String month = date.month.toString().padLeft(2, '0');
    String year = date.year.toString().substring(0);
    if (getDayFirst ?? false) {
      return '$day-$month-$year';
    } else {
      return '$year-$month-$day';
    }
  } else {
    return "";
  }
}

// To build sized boxes

SizedBox buildSizeHeight(double height) {
  return SizedBox(height: height);
}

SizedBox buildSizeWidth(double width) {
  return SizedBox(width: width);
}

// Show Dialogou Box

showBaseDialgueBox({
  Widget? content,
  Widget? title,
  List<Widget>? actions,
  Widget? icon,
  Color? barrierColor,
  bool? barrieDismissible,
}) {
  FocusManager.instance.primaryFocus?.unfocus();
  return Get.dialog(
    SizedBox(
      width: MediaQuery.of(Get.context!).size.width * 0.9,
      child: AlertDialog(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        content: content,
        title: title,
        actions: actions,
        icon: icon,
      ),
    ),
    barrierColor: barrierColor,
    barrierDismissible: barrieDismissible ?? true,
  );
}
// show Time picker

//format time
String formatTime(TimeOfDay time) {
  int hour = time.hourOfPeriod;
  int minute = time.minute;
  String period = time.period == DayPeriod.am ? 'AM' : 'PM';

  return '$hour:${minute.toString().padLeft(2, '0')} $period';
}

//Logout dialogue

/////////////////////////////
String inFormat = "yyyy-MM-dd HH:mm:ss";
String IsoFormat = "yyyy-MM-ddThh:mm:ss";
String outFormat = "dd MMM yyyy";
String inFormat1 = "yyyy-MM-dd";
String outFormat1 = "dd-MM-yyyy";
String outFormat2 = "dd MMM";
String outFormat3 = "dd MMM yyyy, HH:mm a";
String outFormat4 = "dd MMM yyyy, hh:mm a";
String outFormat5 = "dd MMM yyyy, h:mm a";
String F12_Hours = "h:mm a";
String outFormat6 = "dd MMM yyyy • h:mm a";
String time = "dd MMM, h:mm a";

/////////////////////////////

// Future<File?> showMediaPicker({
//   bool? isCropEnabled,
//   bool? showGalleryOption,
//   bool? isFront,
// }) async {
//   FocusManager.instance.primaryFocus?.unfocus();
//   XFile? pickedFile = XFile("");
//   await Get.bottomSheet(
//     Container(
//       alignment: Alignment.center,
//       height: 130,
//       margin: const EdgeInsets.symmetric(
//         horizontal: horizontalScreenPadding,
//         vertical: horizontalScreenPadding,
//       ),
//       padding: const EdgeInsets.only(
//         top: 5,
//         right: horizontalScreenPadding,
//         left: horizontalScreenPadding,
//       ),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(15),
//       ),
//       child: Column(
//         children: [
//           Container(
//             width: 100,
//             height: 4,
//             decoration: BoxDecoration(
//               color: Colors.grey.shade300,
//               borderRadius: BorderRadius.circular(30),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.only(top: 10),
//             child: Row(
//               mainAxisAlignment:
//                   (showGalleryOption ?? true)
//                       ? MainAxisAlignment.spaceAround
//                       : MainAxisAlignment.center,
//               children: [
//                 GestureDetector(
//                   behavior: HitTestBehavior.opaque,
//                   onTap: () async {
//                     await chooseCameraFile(
//                       isCropEnabled,
//                       isFront: isFront,
//                     ).then((value) {
//                       if (value != null) {
//                         pickedFile = XFile(value.path);
//                       }
//                       if (Get.isBottomSheetOpen ?? false) {
//                         Get.back();
//                       }
//                     });
//                     // await ImagePicker().pickImage(source: ImageSource.camera).then((value) {
//                     //   pickedFile = value;
//                     //   if (Get.isBottomSheetOpen??false) {
//                     //     Get.back();
//                     //   }
//                     // });
//                   },
//                   child: const Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(
//                         Icons.camera_alt_outlined,
//                         color: BaseColors.secondaryColor,
//                         size: 60,
//                       ),
//                       BaseText(
//                         topMargin: 10,
//                         value: "Camera",
//                         fontSize: 14,
//                         color: Colors.black,
//                         fontWeight: FontWeight.w400,
//                       ),
//                     ],
//                   ),
//                 ),
//                 Visibility(
//                   visible: showGalleryOption ?? true,
//                   child: GestureDetector(
//                     behavior: HitTestBehavior.opaque,
//                     onTap: () async {
//                       await chooseGalleryFile(isCropEnabled).then((value) {
//                         if (value != null) {
//                           pickedFile = XFile(value.path);
//                         }
//                         if (Get.isBottomSheetOpen ?? false) {
//                           Get.back();
//                         }
//                       });
//                       // await ImagePicker().pickImage(source: ImageSource.gallery).then((value) {
//                       //   pickedFile = value;
//                       //   if (Get.isBottomSheetOpen??false) {
//                       //     Get.back();
//                       //   }
//                       // });
//                     },
//                     child: const Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Icon(
//                           Icons.photo_library_outlined,
//                           color: BaseColors.secondaryColor,
//                           size: 60,
//                         ),
//                         BaseText(
//                           topMargin: 10,
//                           value: "Gallery",
//                           fontSize: 14,
//                           color: Colors.black,
//                           fontWeight: FontWeight.w400,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     ),
//     backgroundColor: Colors.transparent,
//   );
//   return File(pickedFile?.path ?? "");
// }

// Future<File?> chooseCameraFile(bool? isCropEnabled, {bool? isFront}) async {
//   final imgPicker = ImagePicker();
//   File? files;
//   dynamic choosenFile;
//   await imgPicker
//       .pickImage(
//         source: ImageSource.camera,
//         preferredCameraDevice:
//             (isFront ?? false) ? CameraDevice.front : CameraDevice.rear,
//       )
//       .then((value) async {
//         if (value != null) {
//           if (isCropEnabled ?? false) {
//             // choosenFile = await cropImage(File(value.path));
//             choosenFile = File(value.path);
//           } else {
//             choosenFile = File(value.path);
//           }
//         }
//       });
//   if (choosenFile != null) {
//     files = File(choosenFile?.path ?? "");
//   }
//   return files;
// }

// Future<File?> chooseGalleryFile(bool? isCropEnabled) async {
//   final imgPicker = ImagePicker();
//   File? files;
//   dynamic choosenFile;
//   await imgPicker.pickImage(source: ImageSource.gallery).then((value) async {
//     if (value != null) {
//       if (isCropEnabled ?? false) {
//         // choosenFile = await cropImage(File(value.path));
//         choosenFile = File(value.path);
//       } else {
//         choosenFile = File(value.path);
//       }
//     }
//   });
//   if (choosenFile != null) {
//     files = File(choosenFile?.path ?? "");
//   }
//   return files;
// }

// // Future<CroppedFile?> cropImage(File imageFile) async {
// //   CroppedFile? croppedFile;
// //   await ImageCropper()
// //       .cropImage(
// //         sourcePath: imageFile.path,
// //         aspectRatioPresets: [CropAspectRatioPreset.square],
// //         aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
// //         uiSettings: [
// //           AndroidUiSettings(
// //             toolbarTitle: 'Matcha Dates Cropper',
// //             activeControlsWidgetColor: Colors.black,
// //             toolbarColor: CupertinoColors.white,
// //             toolbarWidgetColor: Colors.black,
// //             initAspectRatio: CropAspectRatioPreset.original,
// //             lockAspectRatio: true,
// //             hideBottomControls: false,
// //           ),
// //           IOSUiSettings(
// //             title: 'Matcha Dates Cropper',
// //             rotateButtonsHidden: true,
// //             resetButtonHidden: true,
// //             aspectRatioPickerButtonHidden: true,
// //             aspectRatioLockDimensionSwapEnabled: true,
// //             resetAspectRatioEnabled: true,
// //             aspectRatioLockEnabled: true,
// //           ),
// //         ],
// //       )
// //       .then((value) {
// //         croppedFile = value;
// //       });
// //   return croppedFile;
// // }

// // Show Media Picker for video

// Future<File?> showVideoPicker({bool? showGalleryOption}) async {
//   FocusManager.instance.primaryFocus?.unfocus();
//   XFile? pickedFile = XFile("");
//   await Get.bottomSheet(
//     Container(
//       alignment: Alignment.center,
//       height: 130,
//       margin: const EdgeInsets.symmetric(
//         horizontal: horizontalScreenPadding,
//         vertical: horizontalScreenPadding,
//       ),
//       padding: const EdgeInsets.only(
//         top: 5,
//         right: horizontalScreenPadding,
//         left: horizontalScreenPadding,
//       ),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(15),
//       ),
//       child: Column(
//         children: [
//           Container(
//             width: 100,
//             height: 4,
//             decoration: BoxDecoration(
//               color: Colors.grey.shade300,
//               borderRadius: BorderRadius.circular(30),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.only(top: 10),
//             child: Row(
//               mainAxisAlignment:
//                   (showGalleryOption ?? true)
//                       ? MainAxisAlignment.spaceAround
//                       : MainAxisAlignment.center,
//               children: [
//                 GestureDetector(
//                   behavior: HitTestBehavior.opaque,
//                   onTap: () async {
//                     await ImagePicker()
//                         .pickVideo(
//                           source: ImageSource.camera,
//                           maxDuration: const Duration(seconds: 30),
//                         )
//                         .then((value) {
//                           pickedFile = value;
//                           if (Get.isBottomSheetOpen ?? false) {
//                             Get.back();
//                           }
//                         });
//                   },
//                   child: const Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(
//                         Icons.camera_alt_outlined,
//                         color: BaseColors.secondaryColor,
//                         size: 60,
//                       ),
//                       BaseText(
//                         topMargin: 10,
//                         value: "Camera",
//                         fontSize: 14,
//                         color: Colors.black,
//                         fontWeight: FontWeight.w400,
//                       ),
//                     ],
//                   ),
//                 ),
//                 Visibility(
//                   visible: showGalleryOption ?? true,
//                   child: GestureDetector(
//                     behavior: HitTestBehavior.opaque,
//                     onTap: () async {
//                       await ImagePicker()
//                           .pickVideo(
//                             source: ImageSource.gallery,
//                             maxDuration: const Duration(seconds: 30),
//                           )
//                           .then((value) {
//                             pickedFile = value;
//                             if (Get.isBottomSheetOpen ?? false) {
//                               Get.back();
//                             }
//                           });
//                     },
//                     child: const Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Icon(
//                           Icons.photo_library_outlined,
//                           color: BaseColors.secondaryColor,
//                           size: 60,
//                         ),
//                         BaseText(
//                           topMargin: 10,
//                           value: "Gallery",
//                           fontSize: 14,
//                           color: Colors.black,
//                           fontWeight: FontWeight.w400,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     ),
//     backgroundColor: Colors.transparent,
//   );
//   return File(pickedFile?.path ?? "");
// }

void showBaseLoader({bool? showLoader, bool? isHideAfterTimeOut}) {
  if (showLoader ?? true) {
    Get.context!.loaderOverlay.show();
    if (isHideAfterTimeOut ?? true) {
      Future.delayed(const Duration(seconds: apiTimeOut), () {
        Get.context!.loaderOverlay.hide();
      });
    }
  }
}

void dismissBaseLoader({bool? showLoader}) {
  if (showLoader ?? true) {
    Get.context!.loaderOverlay.hide();
  }
}

showSnackBar({
  bool? isSuccess,
  String? title,
  String? subtitle,
  BuildContext? context,
  bool? removeFast,
}) {
  if (Get.isSnackbarOpen) {
    Get.closeAllSnackbars();
  }

  Get.snackbar(
    duration: removeFast ?? false
        ? const Duration(seconds: 1)
        : const Duration(seconds: 2),
    "",
    "",
    padding: const EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
    titleText: Row(
      children: [
        Expanded(
          child: BaseText(
            value: (title ?? "").isEmpty
                ? (isSuccess ?? false)
                      ? "Success!"
                      : "Error!"
                : title ?? "",
            fontSize: 18,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        GestureDetector(
          onTap: () {
            triggerHapticFeedback();
            Get.closeCurrentSnackbar();
          },
          child: const Icon(Icons.close, color: Colors.white, size: 20),
        ),
      ],
    ),
    messageText: BaseText(
      value: subtitle ?? "",
      fontSize: 13,
      color: Colors.white,
      fontWeight: FontWeight.w400,
    ),
    snackPosition: SnackPosition.TOP,
    margin: const EdgeInsets.only(
      right: horizontalScreenPadding,
      left: horizontalScreenPadding,
      top: 18,
    ),
    backgroundColor: (isSuccess ?? false)
        ? Colors.green.shade900.withValues(alpha: (0.8))
        : Colors.red.shade600.withValues(alpha: (0.8)),
    colorText: Colors.white,
  );

  // final snackBar = SnackBar(
  //   elevation: 0,
  //   margin: EdgeInsets.only(right: horizontalScreenPadding, left: ),
  //   behavior: SnackBarBehavior.floating,
  //   backgroundColor: Colors.transparent,
  //   content: AwesomeSnackbarContent(
  //     title: (title??"").isEmpty ? (isSuccess??false) ? "Success!" : "Error!" : title??"",
  //     message: subtitle??"",
  //     contentType: (isSuccess??false) ? ContentType.success : ContentType.failure,
  //   ),
  // );
  //
  // ScaffoldMessenger.of(context??Get.context!)
  //   ..hideCurrentSnackBar()
  //   ..showSnackBar(snackBar);
}

// showCustomSnackBar(
//     {bool? isSuccess,
//     String? title,
//     String? subtitle,
//     BuildContext? context,
//     bool? removeFast}) {
//   if (Get.isSnackbarOpen) {
//     Get.closeAllSnackbars();
//   } else {
//     Get.showSnackbar(GetSnackBar(
//       duration: removeFast ?? false
//           ? const Duration(seconds: 1)
//           : const Duration(seconds: 2),
//       snackPosition: SnackPosition.TOP,
//       backgroundColor: Colors.transparent,
//       messageText: Container(
//         width: double.maxFinite,
//         padding:
//             const EdgeInsets.only(left: 15.0, top: 10, bottom: 10, right: 15),
//         decoration: BoxDecoration(
//             color: (isSuccess ?? false)
//                 ? Colors.green.shade900.withValues(alpha: (0.98)
//                 : Colors.red.shade600.withValues(alpha: (0.98),
//             borderRadius: BorderRadius.circular(15)),
//         child: Stack(
//           clipBehavior: Clip.none,
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 BaseText(
//                   value: (title ?? "").isEmpty
//                       ? (isSuccess ?? false)
//                           ? "Success!"
//                           : "Error!"
//                       : title ?? "",
//                   topMargin: 0,
//                   bottomMargin: 0,
//                   textAlign: TextAlign.start,
//                   fontSize: 18,
//                   color: Colors.white,
//                   fontWeight: FontWeight.w600,
//                 ),
//                 const SizedBox(
//                   height: 5,
//                 ),
//                 BaseText(
//                   value: subtitle ?? "",
//                   textAlign: TextAlign.start,
//                   fontSize: 18,
//                   topMargin: 0,
//                   bottomMargin: 0,
//                   color: Colors.white,
//                   fontWeight: FontWeight.w600,
//                 ),
//                 const SizedBox(
//                   height: 10,
//                 ),
//               ],
//             ),
//             Visibility(
//               visible: isSuccess ?? false,
//               child: SizedBox(
//                   width: 200,
//                   height: 50,
//                   child: Stack(
//                     alignment: Alignment.center,
//                     children: [
//                       Transform.rotate(
//                         angle: 10,
//                         child: buildSVG(
//                             svg: BaseAssets.splashHeader,
//                             height: 40,
//                             width: 200,
//                             color: BaseColors.white),
//                       ),
//                     ],
//                   )),
//             ),
//             Visibility(
//               visible: isSuccess ?? false,
//               child: Positioned(
//                   bottom: 5,
//                   left: 5,
//                   child: buildSVG(
//                       svg: BaseAssets.splashHeader,
//                       height: 40,
//                       width: 200,
//                       color: Colors.white)),
//             ),
//             Visibility(
//               visible: isSuccess ?? false,
//               child: Positioned(
//                   right: 75,
//                   bottom: -10,
//                   child: buildSVG(
//                       svg: BaseAssets.splashHeader,
//                       height: 40,
//                       width: 200,
//                       color: Colors.white)),
//             ),
//             Visibility(
//               visible: isSuccess ?? false,
//               child: Positioned(
//                   right: 45,
//                   top: -10,
//                   child: buildSVG(
//                       svg: BaseAssets.splashHeader,
//                       height: 40,
//                       width: 200,
//                       color: Colors.white)),
//             ),
//             Positioned(
//               right: 10,
//               top: 20,
//               child: GestureDetector(
//                 onTap: () {
//                   triggerHapticFeedback();
//                   Get.closeCurrentSnackbar();
//                 },
//                 child: const Icon(
//                   Icons.cancel_rounded,
//                   size: 28,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     ));
//   }
// }

Widget customCheckBox({
  required bool value,
  required Function(bool?) onChanged,
  Color? borderColor,
}) {
  return Checkbox(
    value: value,
    onChanged: onChanged,
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
    side: WidgetStateBorderSide.resolveWith((states) {
      return BorderSide(
        color: borderColor != null
            ? value
                  ? BaseColors.primaryColor
                  : borderColor
            : BaseColors.primaryColor,
        width: 1.5,
      );
    }),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(4.0),
      side: BorderSide(
        color: borderColor ?? BaseColors.primaryColor,
        width: 1.0,
      ),
    ),
    checkColor: BaseColors.primaryColor,
    fillColor: const WidgetStatePropertyAll(BaseColors.white),
  );
}

String getMaskedEmail(String email) {
  try {
    List<String> splittedEmail = email.split("@");
    String maskedEmail = "${"*" * splittedEmail[0].length}@${splittedEmail[1]}";

    return maskedEmail;
  } catch (e) {
    return email;
  }
}

String getAddressTypeNameByID({required String addressTypeID}) {
  switch (addressTypeID) {
    case "1":
      return "Home";
    case "2":
      return "Work";
    case "3":
      return "Friends & Family";
    case "4":
      return "Other";
    default:
      return "Home";
  }
}

String getAddressTypeNumber({required String getAddressTypeName}) {
  switch (getAddressTypeName) {
    case "Home":
      return "1";
    case "Work":
      return "2";
    case "Friends & Family":
      return "3";
    case "Other":
      return "4";
    default:
      return "1";
  }
}

String getBookingDetailsStatusTitle({
  required String bookingDetailStatusNumber,
}) {
  switch (bookingDetailStatusNumber) {
    case "0":
      return "Not Accepted";
    case "1":
      return "Not Accepted";
    case "2":
      return "Pick-Up!";
    case "3":
      return "On The Way";
    case "4":
      return "Deliver Back To Home";
    case "5":
      return "Completed";
    default:
      return "Not Accepted";
  }
}

void clearSessionData() {
  triggerHapticFeedback();
  BaseStorage.box.erase();
  Get.offAll(() => const SplashScreen());
}

Widget cachedNetworkImage({
  required String image,
  BoxFit? fit,
  Alignment? alignment,
  double? height,
  double? width,
  double? borderRadius,
}) {
  // log("Img Url--->>> $image");
  return ClipRRect(
    borderRadius: BorderRadius.circular(borderRadius ?? 0),
    child: CachedNetworkImage(
      imageUrl: /*ApiEndPoints().imgBaseUrl + */ image,
      fit: fit ?? BoxFit.cover,
      alignment: alignment ?? Alignment.topCenter,
      height: height ?? 100,
      width: width ?? 100,
      // progressIndicatorBuilder: (context, url, progress) => BaseShimmer(
      //       height: height ?? 100,
      //       width: width ?? 100,
      //     ),
      placeholder: (context, url) => BaseShimmer(
        height: height ?? 100,
        width: width ?? 100,
        borderRadius: 0,
      ),
      repeat: ImageRepeat.noRepeat,
      errorWidget: (context, url, error) => Container(
        height: height ?? 100,
        width: width ?? 100,
        decoration: const BoxDecoration(color: BaseColors.greyColorExtraLight),
        child: Padding(
          padding: const EdgeInsets.all(20),
          // child: Image.asset(BaseAssets.carImage),
        ),
      ),
    ),
  );
}

extension StringExtension on String {
  String toCamelCase() {
    return split(' ')
        .map(
          (word) => word.isEmpty
              ? ''
              : word[0].toUpperCase() + word.substring(1).toLowerCase(),
        )
        .join(' ');
  }
}
