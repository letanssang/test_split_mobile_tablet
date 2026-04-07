import 'package:flutter/material.dart';
import 'item_detail_view.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mobile-only screen: Auto-close if screen becomes wide (Tablet mode)
    // Synchronize with AdaptiveSplitLayout breakpoint (default 600)
    if (MediaQuery.of(context).size.width >= 600) {
      if (Navigator.of(context).canPop()) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Navigator.of(context).pop();
        });
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Detail')),
      body: const ItemDetailView(),
    );
  }
}
