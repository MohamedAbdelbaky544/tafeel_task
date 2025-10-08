import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tafeel_task/core/domain/entity/failures.dart';
import 'package:tafeel_task/core/domain/entity/paginated_list.dart';
import 'package:tafeel_task/core/domain/use_case/use_case.dart';
import 'package:tafeel_task/users/domain/enities/user.dart';
import 'package:tafeel_task/users/domain/repositories/user_repository.dart';

@lazySingleton
class GetUsersUseCase extends UseCase<PaginatedList<User>, int> {
  final UserRepository repository;

  GetUsersUseCase({required this.repository});

  @override
  Future<Either<Failure, PaginatedList<User>>> call(int params) {
    return repository.getUsers(page: params);
  }
}
