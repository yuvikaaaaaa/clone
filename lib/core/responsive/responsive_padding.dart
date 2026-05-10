import 'package:flutter/material.dart';
import 'breakpoints.dart';

class ResponsivePadding extends StatelessWidget {
  final Widget child;

  const ResponsivePadding({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    double padding = 16;

    if (width >= AppBreakpoints.desktop) {
      padding = 48;
    } else if (width >= AppBreakpoints.tablet) {
      padding = 24;
    }

    return Padding(padding: EdgeInsets.all(padding), child: child);
  }
}
