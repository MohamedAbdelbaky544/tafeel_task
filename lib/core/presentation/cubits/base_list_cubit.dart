import 'package:flutter_bloc/flutter_bloc.dart';

abstract class BaseListCubit<S, Params> extends Cubit<S> {
  BaseListCubit(super.initialState);

  void get({Params? params});
}
