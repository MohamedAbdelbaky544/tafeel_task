import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tafeel_task/core/presentation/base_state/base_state.dart';
import 'package:tafeel_task/core/presentation/extension/theme.dart';
import 'package:tafeel_task/core/presentation/extension/tr.dart';
import 'package:tafeel_task/injection.dart';
import 'package:tafeel_task/users/domain/enities/user.dart';
import 'package:tafeel_task/users/presentation/cubits/get_user_by_id_cubit.dart';
import 'package:tafeel_task/users/presentation/widgets/error_view.dart';
import 'package:tafeel_task/users/presentation/widgets/loader.dart';
import 'package:tafeel_task/users/presentation/widgets/logs_widget.dart';

class UserDetailsPage extends StatefulWidget {
  static const path = 'User-Details-Page';
  const UserDetailsPage({super.key, required this.id});
  final int id;
  @override
  State<UserDetailsPage> createState() => _UserDetailsPageState();
}

class _UserDetailsPageState extends State<UserDetailsPage> {
  final GetUserByIdCubit cubit = getIt<GetUserByIdCubit>();

  @override
  void initState() {
    super.initState();
    cubit.getUserById(id: widget.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: Icon(Icons.arrow_back_ios_new, color: context.appColor.primary),
        ),
        centerTitle: true,
        title: Text(
          context.translation.userDetails,

          style: context.textTheme.titleLarge?.copyWith(
            color: context.appColor.primary,
          ),
        ),
      ),
      body: BlocBuilder<GetUserByIdCubit, BaseState<User>>(
        bloc: cubit,

        builder: (context, state) {
          if (state.isInProgress) {
            return const Loader();
          } else if (state.isFailure) {
            return ErrorView(
              failure: state.failure,
              onRetry: () {
                cubit.getUserById(id: widget.id);
              },
            );
          } else {
            return SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 150,
                        width: 150,
                        decoration: BoxDecoration(shape: BoxShape.circle),
                        clipBehavior: Clip.antiAlias,
                        child: CachedNetworkImage(
                          imageUrl: state.item!.avatar,
                          fit: BoxFit.contain,
                          errorWidget: (context, url, error) =>
                              const Icon(Icons.error, size: 32),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      "${state.item!.firstName} ${state.item!.lastName}",
                      textAlign: TextAlign.center,
                      style: context.textTheme.titleLarge?.copyWith(
                        color: context.appColor.primary,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      state.item!.email,
                      textAlign: TextAlign.center,
                      style: context.textTheme.titleSmall?.copyWith(
                        color: context.appColor.lightGrey,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),
                  LogsWidget(),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
