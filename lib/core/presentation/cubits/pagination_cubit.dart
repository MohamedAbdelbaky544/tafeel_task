import 'package:tafeel_task/core/presentation/base_state/base_paginated_list_state.dart';
import 'package:tafeel_task/core/presentation/cubits/base_list_cubit.dart';

abstract class PaginationCubit<T, Params>
    extends BaseListCubit<BasePaginatedListState<T>, Params> {
  PaginationCubit(super.initialState);

  @override
  void get({Params? params});

  void paginate();

  PaginationCubit<T, Params>? newInstance() {
    return null;
  }
}
