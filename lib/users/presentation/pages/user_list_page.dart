import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tafeel_task/core/presentation/base_state/base_paginated_list_state.dart';
import 'package:tafeel_task/core/presentation/extension/theme.dart';
import 'package:tafeel_task/core/presentation/extension/tr.dart';
import 'package:tafeel_task/injection.dart';
import 'package:tafeel_task/users/domain/enities/user.dart';
import 'package:tafeel_task/users/presentation/cubits/get_user_cubit.dart';
import 'package:tafeel_task/users/presentation/pages/user_details_page.dart';
import 'package:tafeel_task/users/presentation/widgets/error_view.dart';
import 'package:tafeel_task/users/presentation/widgets/loader.dart';
import 'package:cached_network_image/cached_network_image.dart';

class UserListPage extends StatefulWidget {
  static const String path = '/user-list-page';
  const UserListPage({super.key});

  @override
  State<UserListPage> createState() => _UserListPageState();
}

class _UserListPageState extends State<UserListPage> {
  final GetUserCubit cubit = getIt<GetUserCubit>();

  @override
  void initState() {
    super.initState();
    cubit.get(params: 1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          context.translation.home,
          style: context.textTheme.titleLarge?.copyWith(
            color: context.appColor.primary,
          ),
        ),
      ),

      body: BlocConsumer<GetUserCubit, BasePaginatedListState<User>>(
        bloc: cubit,
        listener: (context, state) {},
        builder: (context, state) {
          if (state.isInProgress) {
            return const Loader();
          } else if (state.isFailure) {
            return ErrorView(
              failure: state.failure,
              onRetry: () {
                cubit.get(params: 1);
              },
            );
          } else {
            return NotificationListener<ScrollNotification>(
              onNotification: (notification) {
                if (notification is UserScrollNotification) {
                  if ((notification.direction == ScrollDirection.reverse) ||
                      (notification.direction == ScrollDirection.idle) &&
                          state.isSuccess) {
                    double maxScroll = notification.metrics.maxScrollExtent;
                    double currentScroll = notification.metrics.pixels;
                    double delta = 100.0;

                    if (maxScroll - currentScroll <= delta) {
                      if (!cubit.state.hasReachedMax) {
                        cubit.paginate();
                      }
                    }
                  }
                }
                return false;
              },
              child: RefreshIndicator(
                onRefresh: () async {
                  cubit.get(params: 1);
                },
                child: Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: state.items.length,
                        shrinkWrap: true,
                        padding: EdgeInsets.all(8),
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () => context.pushNamed(
                              UserDetailsPage.path,
                              queryParameters: {
                                'id': state.items[index].id.toString(),
                              },
                            ),
                            child: Container(
                              margin: EdgeInsets.all(8),
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: context.appColor.whiteColor,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(20),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    offset: const Offset(0, 0),
                                    spreadRadius: -10,
                                    blurRadius: 15,
                                    color: context.appColor.primary,
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        height: 100,
                                        width: 100,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                        ),
                                        clipBehavior: Clip.antiAlias,
                                        child: CachedNetworkImage(
                                          imageUrl: state.items[index].avatar,
                                          fit: BoxFit.contain,
                                          errorWidget: (context, url, error) =>
                                              const Icon(Icons.error, size: 32),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Center(
                                    child: Text(
                                      "${state.items[index].firstName} ${state.items[index].lastName}",
                                      textAlign: TextAlign.center,
                                      style: context.textTheme.titleLarge
                                          ?.copyWith(
                                            color: context.appColor.primary,
                                          ),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Center(
                                    child: Text(
                                      state.items[index].email,
                                      textAlign: TextAlign.center,
                                      style: context.textTheme.titleSmall
                                          ?.copyWith(
                                            color: context.appColor.lightGrey,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    if (state.isPaginateInProgress)
                      Padding(
                        padding: EdgeInsetsGeometry.symmetric(vertical: 8),
                        child: const Loader(),
                      ),
                  ],
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
