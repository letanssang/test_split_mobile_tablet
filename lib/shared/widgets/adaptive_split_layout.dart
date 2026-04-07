import 'package:flutter/material.dart';

class AdaptiveSplitLayout extends StatefulWidget {
  final Widget Function(BuildContext context, bool isSplit) menuBuilder;
  final WidgetBuilder detailBuilder;
  final double breakpoint;
  final double menuWidth;
  final Function(bool isSplit)? onLayoutModeChanged;

  const AdaptiveSplitLayout({
    super.key,
    required this.menuBuilder,
    required this.detailBuilder,
    this.breakpoint = 600,
    this.menuWidth = 300,
    this.onLayoutModeChanged,
  });

  @override
  State<AdaptiveSplitLayout> createState() => _AdaptiveSplitLayoutState();
}

class _AdaptiveSplitLayoutState extends State<AdaptiveSplitLayout> {
  bool? _wasSplit;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSplit = constraints.maxWidth >= widget.breakpoint;

        // Detect layout change
        if (_wasSplit != null && _wasSplit != isSplit) {
          // Use addPostFrameCallback to avoid calling setState (or navigation) during build
          WidgetsBinding.instance.addPostFrameCallback((_) {
            widget.onLayoutModeChanged?.call(isSplit);
          });
        }
        _wasSplit = isSplit;

        if (isSplit) {
          // Tablet Layout: Split View
          return Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: widget.menuWidth,
                child: widget.menuBuilder(context, true),
              ),
              const VerticalDivider(width: 1, thickness: 1),
              Expanded(child: widget.detailBuilder(context)),
            ],
          );
        } else {
          // Mobile Layout: Show Menu only (Detail is pushed via Navigator)
          return widget.menuBuilder(context, false);
        }
      },
    );
  }
}
