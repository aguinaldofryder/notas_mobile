import 'package:flutter/material.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:go_router/go_router.dart';
import 'package:notas/routing/routes.dart';
import 'package:notas/ui/auth/login/view_models/login_viewmodel.dart';
import 'package:notas/ui/core/localization/applocalization.dart';
import 'package:notas/ui/core/ui/action_button.dart';
import 'package:notas/ui/themes/dimens.dart';
import 'package:notas/utils/result.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.viewModel});

  final LoginViewModel viewModel;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.login.addListener(_onResult);
  }

  @override
  void didUpdateWidget(covariant LoginScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    oldWidget.viewModel.login.removeListener(_onResult);
    widget.viewModel.login.addListener(_onResult);
  }

  @override
  void dispose() {
    widget.viewModel.login.removeListener(_onResult);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalization.of(context).appName)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Padding(
            padding: Dimens.of(context).edgeInsetsScreenSymmetric,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ListenableBuilder(
                  listenable: widget.viewModel.login,
                  builder: (context, _) {
                    return ActionButton(
                      onPressed: () {
                        widget.viewModel.login.execute();
                      },
                      child: Text(AppLocalization.of(context).login),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _onResult() {
    final login = widget.viewModel.login;
    if (login.completed) {
      widget.viewModel.login.clearResult();
      context.go(Routes.home);
    }

    if (login.error) {
      final exception = (login.result as Error<void>).error;
      login.clearResult();

      // usuário cancelou a autenticação
      if (exception is FlutterAppAuthUserCancelledException) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalization.of(context).errorWhileLogin)),
      );
    }
  }
}
