import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tafeel_task/core/data/repository/base_repository_impl.dart';
import 'package:tafeel_task/core/domain/entity/failures.dart';
import 'package:tafeel_task/core/domain/entity/paginated_list.dart';
import 'package:tafeel_task/users/data/data_source/remote/user_remote_data_source.dart';
import 'package:tafeel_task/users/data/models/user_model/user_model.dart';
import 'package:tafeel_task/users/domain/enities/user.dart';
import 'package:tafeel_task/users/domain/repositories/user_repository.dart';

@LazySingleton(as: UserRepository)
class UserRepositoryImpl extends BaseRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remote;

  UserRepositoryImpl(super._logger, this.remote);

  @override
  Future<Either<Failure, User>> getUserById({required int id}) async {
    return request(() async {
      final result = await remote.getUserById(id: id);

      return right(result.data!.toDomain());
    });
  }

  @override
  Future<Either<Failure, PaginatedList<User>>> getUsers({required int page}) {
    return request(() async {
      final result = await remote.getUsersList(page: page);

      return right(
        PaginatedList(
          totalPages: result.totalPages!,
          page: result.page!,
          data: result.data!.map((e) => e.toDomain()).toList(),
        ),
      );
    });
  }
}
