import 'package:flutter/material.dart';

import 'package:loading_indicator/loading_indicator.dart';
import 'package:hslms/common/config/app_packages.dart' show AppColors;

class AppFutureBuilder extends StatelessWidget {
  final Future<void> Function() fetchData;
  final Widget Function() successBuilder;
  final Widget Function(dynamic) errorBuilder;
  final double? loadingIndicatorHeight;
  final Color? loadingIndicatorColor;

  const AppFutureBuilder({
    Key? key,
    required this.fetchData,
    required this.successBuilder,
    required this.errorBuilder,
    this.loadingIndicatorHeight,
    this.loadingIndicatorColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: fetchData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting ||
            (snapshot.connectionState == ConnectionState.done &&
                snapshot.hasData)) {
          return SizedBox(
            height: loadingIndicatorHeight ?? 42.0,
            child: LoadingIndicator(
              indicatorType: Indicator.ballPulse,
              colors: loadingIndicatorColor != null
                  ? [loadingIndicatorColor!]
                  : [AppColors.linkWater],
            ),
          );
        } else if (snapshot.hasError) {
          return errorBuilder(snapshot.error);
        } else {
          return successBuilder();
        }
      },
    );
  }
}