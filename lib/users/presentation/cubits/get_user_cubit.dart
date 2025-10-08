import 'package:injectable/injectable.dart';
import 'package:tafeel_task/core/presentation/base_state/base_paginated_list_state.dart';
import 'package:tafeel_task/core/presentation/cubits/pagination_cubit.dart';
import 'package:tafeel_task/users/domain/enities/user.dart';
import 'package:tafeel_task/users/domain/use_cases/get_users_use_case.dart';

@injectable
class GetUserCubit extends PaginationCubit<User, int> {
  final GetUsersUseCase useCase;
  late int totalPages;
  int existPage = 1;

  int ourParam = 1;
  GetUserCubit(this.useCase) : super(const BasePaginatedListState());

  @override
  void get({int? params}) async {
    emit(state.setInProgressState());
    final result = await useCase.call(params!);
    result.fold((failure) => emit(state.setFailureState(failure)), (result) {
      totalPages = result.totalPages;
      existPage = result.page;
      emit(state.setSuccessState(result.data));
    });
  }

  @override
  void paginate() async {
    if (state.pages! < totalPages && !state.isPaginateInProgress) {
      emit(state.copyWith(status: PaginatedListStatus.paginateInProgress));

      final result = await useCase.call(state.pages! + 1);
      result.fold(
        (l) => emit(
          state.copyWith(
            status: PaginatedListStatus.paginateFailure,
            failure: l,
          ),
        ),
        (r) {
          totalPages = r.totalPages;
          existPage = r.page;
          final items = state.items..addAll(r.data);
          emit(
            state.copyWith(
              status: PaginatedListStatus.success,
              items: items,
              newItems: r.data,
              hasReachedMax: r.page == r.totalPages,
            ),
          );
        },
      );
    }
  }
}
