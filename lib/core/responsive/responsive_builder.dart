import 'package:flutter/material.dart';
import 'breakpoints.dart';

class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, DeviceType type) builder;

  const ResponsiveBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    if (width >= AppBreakpoints.desktop) {
      return builder(context, DeviceType.desktop);
    } else if (width >= AppBreakpoints.tablet) {
      return builder(context, DeviceType.tablet);
    } else {
      return builder(context, DeviceType.mobile);
    }
  }
}

enum DeviceType { mobile, tablet, desktop }
