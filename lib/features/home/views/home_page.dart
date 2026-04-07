import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../item_list/views/item_list_view.dart';
import '../../item_detail/views/item_detail_view.dart';
import '../../item_detail/views/detail_screen.dart';
import '../../item_detail/cubits/selection_cubit.dart';
import '../../../shared/widgets/adaptive_split_layout.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: AdaptiveSplitLayout(
        onLayoutModeChanged: (isSplit) {
          // If switching to mobile (isSplit == false) and we have a selection
          if (!isSplit) {
            final state = context.read<SelectionCubit>().state;
            if (state is SelectionLoaded) {
              // Restore navigation state
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const DetailScreen()),
              );
            }
          } else {
            // If switching to Tablet (isSplit == true)
            // We might want to pop the DetailScreen if it's currently on top
            // But this requires checking the Navigator stack which is tricky.
            // For now, let's keep it simple. If the user is on DetailScreen,
            // resizing to tablet will show a weird full-screen detail.
            // A simple fix is attempting to pop if we can.
            Navigator.of(context).popUntil((route) => route.isFirst);
          }
        },
        menuBuilder: (context, isSplit) {
          return ItemListView(
            selectedItemId:
                isSplit &&
                    context.watch<SelectionCubit>().state is SelectionLoaded
                ? (context.watch<SelectionCubit>().state as SelectionLoaded)
                      .selectedItem
                      .id
                : null,
            onItemTap: (item) {
              context.read<SelectionCubit>().selectItem(item.id);
              if (!isSplit) {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const DetailScreen()),
                );
              }
            },
          );
        },
        detailBuilder: (context) => const ItemDetailView(),
      ),
    );
  }
}
