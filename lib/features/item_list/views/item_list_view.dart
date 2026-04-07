import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/list_cubit.dart';
import '../../../models/item_models.dart';

class ItemListView extends StatelessWidget {
  final Function(ItemListModel) onItemTap;
  final String? selectedItemId;

  const ItemListView({super.key, required this.onItemTap, this.selectedItemId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ListCubit, ListState>(
      builder: (context, state) {
        if (state is ListLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is ListLoaded) {
          return ListView.builder(
            itemCount: state.items.length,
            itemBuilder: (context, index) {
              final item = state.items[index];
              final isSelected = item.id == selectedItemId;
              return ListTile(
                selected: isSelected,
                selectedTileColor: Colors.blue.withValues(alpha: 0.1),
                title: Text(item.title),
                subtitle: Text(
                  item.shortDescription,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () => onItemTap(item),
                trailing: const Icon(Icons.chevron_right),
              );
            },
          );
        } else {
          return const Center(child: Text('Something went wrong!'));
        }
      },
    );
  }
}
