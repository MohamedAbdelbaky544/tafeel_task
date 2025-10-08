import 'package:dartz/dartz.dart';
import 'package:tafeel_task/core/domain/entity/failures.dart';
import 'package:tafeel_task/core/domain/entity/paginated_list.dart';
import 'package:tafeel_task/users/domain/enities/user.dart';

abstract class UserRepository {
  Future<Either<Failure, User>> getUserById({required int id});
  Future<Either<Failure, PaginatedList<User>>> getUsers({required int page});
}
