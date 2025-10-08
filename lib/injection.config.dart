// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:logger/logger.dart' as _i974;
import 'package:tafeel_task/injectable_module.dart' as _i1063;
import 'package:tafeel_task/users/data/data_source/remote/user_remote_data_source.dart'
    as _i843;
import 'package:tafeel_task/users/data/repositories/user_repository_impl.dart'
    as _i895;
import 'package:tafeel_task/users/domain/repositories/user_repository.dart'
    as _i420;
import 'package:tafeel_task/users/domain/use_cases/get_user_by_id_use_case.dart'
    as _i625;
import 'package:tafeel_task/users/domain/use_cases/get_users_use_case.dart'
    as _i220;
import 'package:tafeel_task/users/presentation/cubits/get_user_by_id_cubit.dart'
    as _i18;
import 'package:tafeel_task/users/presentation/cubits/get_user_cubit.dart'
    as _i579;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final injectableModule = _$InjectableModule();
    gh.lazySingleton<_i361.Dio>(() => injectableModule.dioInstance);
    gh.lazySingleton<_i974.Logger>(() => injectableModule.logger);
    gh.lazySingleton<_i843.UserRemoteDataSource>(
      () => _i843.UserRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i420.UserRepository>(
      () => _i895.UserRepositoryImpl(
        gh<_i974.Logger>(),
        gh<_i843.UserRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i220.GetUsersUseCase>(
      () => _i220.GetUsersUseCase(repository: gh<_i420.UserRepository>()),
    );
    gh.lazySingleton<_i625.GetUserByIdUseCase>(
      () => _i625.GetUserByIdUseCase(repository: gh<_i420.UserRepository>()),
    );
    gh.factory<_i579.GetUserCubit>(
      () => _i579.GetUserCubit(gh<_i220.GetUsersUseCase>()),
    );
    gh.factory<_i18.GetUserByIdCubit>(
      () => _i18.GetUserByIdCubit(useCase: gh<_i625.GetUserByIdUseCase>()),
    );
    return this;
  }
}

class _$InjectableModule extends _i1063.InjectableModule {}
