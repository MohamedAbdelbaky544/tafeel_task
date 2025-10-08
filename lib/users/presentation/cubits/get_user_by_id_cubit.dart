import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:tafeel_task/users/domain/enities/user.dart';
import 'package:tafeel_task/core/presentation/base_state/base_state.dart';
import 'package:tafeel_task/users/domain/use_cases/get_user_by_id_use_case.dart';

@injectable
class GetUserByIdCubit extends Cubit<BaseState<User>> {
  final GetUserByIdUseCase useCase;

  GetUserByIdCubit({required this.useCase}) : super(const BaseState());

  void getUserById({required int id}) async {
    emit(state.setInProgressState());
    final result = await useCase.call(id);
    result.fold(
      (failure) => emit(state.setFailureState(failure)),
      (user) => emit(state.setSuccessState(user)),
    );
  }
}
