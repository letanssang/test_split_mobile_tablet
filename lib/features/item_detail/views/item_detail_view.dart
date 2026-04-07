import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/selection_cubit.dart';
import 'widgets/item_header.dart';
import 'widgets/item_body.dart';

class ItemDetailView extends StatelessWidget {
  const ItemDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectionCubit, SelectionState>(
      builder: (context, state) {
        if (state is SelectionLoaded) {
          final item = state.selectedItem;

          // Shared Components (REUSED)
          final header = ItemHeader(title: item.title);
          final body = ItemBody(
            description: item.fullDescription,
            extraData: item.extraData,
          );

          return LayoutBuilder(
            builder: (context, constraints) {
              // Decide Layout based on width
              // Note: In Split View, this widget might be in a smaller pane (e.g. 50% width).
              // So we check if *this specific area* is wide enough.
              bool useWideLayout = constraints.maxWidth > 500;

              return Padding(
                padding: const EdgeInsets.all(24.0),
                child: useWideLayout
                    ? _buildWideLayout(header, body) // Layout A (Tablet/Wide)
                    : _buildNarrowLayout(
                        header,
                        body,
                      ), // Layout B (Mobile/Narrow)
              );
            },
          );
        } else if (state is SelectionLoading) {
          return const Center(child: CircularProgressIndicator());
        } else {
          return const Center(child: Text('Select an item to view details'));
        }
      },
    );
  }

  // --- Layout A: Wide (Tablet style) ---
  // Side-by-side or specialized arrangement
  Widget _buildWideLayout(Widget header, Widget body) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // On Tablet, maybe we want a Big Banner Header?
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          color: Colors.blue.shade50,
          child: header,
        ),
        const SizedBox(height: 24),
        Expanded(child: SingleChildScrollView(child: body)),
      ],
    );
  }

  // --- Layout B: Narrow (Mobile style) ---
  // Simple vertical stack
  Widget _buildNarrowLayout(Widget header, Widget body) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        header, // Standard header
        const SizedBox(height: 16),
        Expanded(child: SingleChildScrollView(child: body)),
      ],
    );
  }
}
