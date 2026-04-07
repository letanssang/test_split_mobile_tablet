import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../models/item_models.dart';
import '../../../repositories/mock_repository.dart';

// States
abstract class SelectionState extends Equatable {
  const SelectionState();
  @override
  List<Object?> get props => [];
}

class SelectionInitial extends SelectionState {}

class SelectionLoading extends SelectionState {}

class SelectionLoaded extends SelectionState {
  final ItemDetailModel selectedItem;
  const SelectionLoaded(this.selectedItem);
  @override
  List<Object?> get props => [selectedItem];
}

// Cubit
class SelectionCubit extends Cubit<SelectionState> {
  final MockRepository _repository;

  SelectionCubit({required MockRepository repository})
    : _repository = repository,
      super(SelectionInitial());

  void selectItem(String id) async {
    emit(SelectionLoading());
    try {
      final item = await _repository.getItemDetail(id);
      emit(SelectionLoaded(item));
    } catch (_) {
      // Handle error
    }
  }

  void clearSelection() {
    emit(SelectionInitial());
  }
}
