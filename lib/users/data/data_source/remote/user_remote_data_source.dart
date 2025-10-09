import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import 'package:tafeel_task/core/data/models/base_response/base_response.dart';
import 'package:tafeel_task/users/data/models/user_model/user_model.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
part 'user_remote_data_source.g.dart';

abstract class UserRemoteDataSource {
  Future<BaseResponse<List<UserModel>>> getUsersList({required int page});
  Future<BaseResponse<UserModel>> getUserById({required int id});
}

@LazySingleton(as: UserRemoteDataSource)
@RestApi(baseUrl: '')
abstract class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  @factoryMethod
  factory UserRemoteDataSourceImpl(Dio dio) {
    return _UserRemoteDataSourceImpl(dio, baseUrl: 'https://reqres.in/api/');
  }

  @override
  @GET('users?page={page}')
  Future<BaseResponse<List<UserModel>>> getUsersList({
    @Path() required int page,
  });

  @override
  @GET('users/{id}')
  Future<BaseResponse<UserModel>> getUserById({@Path() required int id});
}
