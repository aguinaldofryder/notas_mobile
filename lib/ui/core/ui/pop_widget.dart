import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:notas/ui/core/ui/dialog/exit_dialog.dart';

class PopWidget extends StatelessWidget {
  final Widget child;
  final String nextRoute;

  const PopWidget({super.key, required this.child, this.nextRoute = ''});

  @override
  Widget build(BuildContext context) {
    return PopScope<bool>(
        onPopInvokedWithResult: (didPop, result) => () {
          if (nextRoute.isEmpty) {
            showExitDialog(context);
            return Future.value(false);
          } else {
            context.go(nextRoute);
            return Future.value(false);
          }
        },
        child: child);
  }
}
