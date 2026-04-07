import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'repositories/mock_repository.dart';
import 'features/item_list/cubits/list_cubit.dart';
import 'features/item_detail/cubits/selection_cubit.dart';
import 'features/home/views/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => MockRepository(),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                ListCubit(repository: context.read<MockRepository>())
                  ..loadItems(),
          ),
          BlocProvider(
            create: (context) =>
                SelectionCubit(repository: context.read<MockRepository>()),
          ),
        ],
        child: MaterialApp(
          title: 'Flutter Split View Demo',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
          home: const HomePage(title: 'Split View Demo'),
        ),
      ),
    );
  }
}
