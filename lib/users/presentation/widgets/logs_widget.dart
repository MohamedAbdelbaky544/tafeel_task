import 'package:flutter/material.dart';
import 'package:tafeel_task/core/presentation/extension/theme.dart';
import 'package:tafeel_task/core/presentation/extension/tr.dart';
import 'package:tafeel_task/users/presentation/widgets/loader.dart';

class LogsWidget extends StatefulWidget {
  const LogsWidget({super.key});

  @override
  State<LogsWidget> createState() => _LogsWidgetState();
}

class _LogsWidgetState extends State<LogsWidget> {
  bool isLoading = true;

  @override
  void initState() {
    Future.delayed(Duration(seconds: 3)).then(
      (e) => setState(() {
        isLoading = false;
      }),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      margin: EdgeInsets.all(8),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: context.appColor.whiteColor,
        borderRadius: BorderRadius.all(Radius.circular(20)),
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
        children: [
          Text(
            context.translation.logs,
            style: context.textTheme.titleLarge?.copyWith(
              color: context.appColor.primary,
            ),
          ),
          SizedBox(
            height: 250,
            child: isLoading
                ? Center(child: Loader())
                : Center(
                    child: Text(
                      context.translation.sorryNoLogsFound,
                      textAlign: TextAlign.center,
                      style: context.textTheme.titleSmall?.copyWith(
                        color: context.appColor.lightGrey,
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
