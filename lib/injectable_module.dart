import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';

@module
abstract class InjectableModule {
  @lazySingleton
  Dio get dioInstance {
    final dio = Dio(
      BaseOptions(
        headers: {'Accept': '*/*'},
        validateStatus: (statusCode) {
          if (statusCode != null) {
            if (200 <= statusCode && statusCode < 300) {
              return true;
            } else {
              return false;
            }
          } else {
            return false;
          }
        },
      ),
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) async {
          request.sendTimeout = (request.data is FormData)
              ? const Duration(milliseconds: 300000)
              : const Duration(milliseconds: 60000);
          request.connectTimeout = const Duration(milliseconds: 30000);
          request.receiveTimeout = const Duration(milliseconds: 60000);

          return handler.next(request);
        },
      ),
    );
    dio.interceptors.add(
      LogInterceptor(
        responseBody: true,
        requestBody: true,
        logPrint: (obj) {
          debugPrint(obj.toString());
        },
      ),
    );

    return dio;
  }

  @lazySingleton
  Logger get logger => Logger();
}

FormData copyFormData(FormData original) {
  FormData newFormData = FormData();

  for (var field in original.fields) {
    newFormData.fields.add(MapEntry(field.key, field.value));
  }

  for (var file in original.files) {
    newFormData.files.add(MapEntry(file.key, file.value.clone()));
  }

  return newFormData;
}
