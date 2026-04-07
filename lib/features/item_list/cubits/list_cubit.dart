import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../models/item_models.dart';
import '../../../repositories/mock_repository.dart';

// States
abstract class ListState extends Equatable {
  const ListState();
  @override
  List<Object> get props => [];
}

class ListLoading extends ListState {}

class ListLoaded extends ListState {
  final List<ItemListModel> items;
  const ListLoaded(this.items);
  @override
  List<Object> get props => [items];
}

// Cubit
class ListCubit extends Cubit<ListState> {
  final MockRepository _repository;

  ListCubit({required MockRepository repository})
    : _repository = repository,
      super(ListLoading());

  void loadItems() async {
    // loading state is initial, or we can emit it again if refreshing
    if (state is! ListLoading) emit(ListLoading());

    try {
      final items = await _repository.getItems();
      emit(ListLoaded(items));
    } catch (_) {
      // Handle error state if needed
    }
  }
}
