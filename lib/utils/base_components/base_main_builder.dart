import 'package:flutter/material.dart';

import 'package:go_dating_task/utils/base_colors.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:go_dating_task/utils/base_components/custom_grey_error_screen.dart';

import 'package:scaled_app/scaled_app.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class BaseMainBuilder extends StatelessWidget {
  final BuildContext context;
  final Widget? child;
  const BaseMainBuilder({
    super.key,
    required this.context,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    ErrorWidget.builder = (FlutterErrorDetails errorDetails) {
      return CustomisedGreyErrorScreen(errorDetails: errorDetails);
    };
    return MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: const TextScaler.linear(1.0)),
      child: Column(
        children: [
          Expanded(
            child: LoaderOverlay(
              overlayColor: Colors.white.withValues(alpha: 0.4),
              overlayWidgetBuilder: (_) {
                return Center(
                  child: SpinKitDancingSquare(color: BaseColors.primaryColor),
                );
              },
              child: MediaQuery(
                data: MediaQuery.of(context).scale(),
                child: child!,
              ),
            ),
          ),
          // StreamBuilder(
          //   stream: Connectivity().onConnectivityChanged,
          //   builder: (BuildContext context,
          //       AsyncSnapshot<ConnectivityResult> connectivity) {
          //     return Visibility(
          //       visible: connectivity.data != ConnectivityResult.mobile &&
          //           connectivity.data != ConnectivityResult.wifi,
          //       child: SizedBox(
          //         height: 25,
          //         child: Scaffold(
          //           backgroundColor: Colors.red,
          //           body: Visibility(
          //             visible: connectivity.data != ConnectivityResult.mobile &&
          //                 connectivity.data != ConnectivityResult.wifi,
          //             child: Container(
          //               height: 25,
          //               color: (connectivity.data !=
          //                           ConnectivityResult.mobile &&
          //                       connectivity.data != ConnectivityResult.wifi)
          //                   ? Colors.red
          //                   : Colors.green.shade800,
          //               width: MediaQuery.of(context).size.width,
          //               alignment: Alignment.center,
          //               child: const BaseText(
          //                 value: "No Connection!",
          //                 fontSize: 14,
          //                 color: Colors.white,
          //                 fontWeight: FontWeight.w500,
          //               ),
          //             ),
          //           ),
          //         ),
          //       ),
          //     );
          //   },
          // ),
        ],
      ),
    );
  }
}
