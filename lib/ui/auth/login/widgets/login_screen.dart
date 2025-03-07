import 'package:flutter/material.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:go_router/go_router.dart';
import 'package:notas/routing/routes.dart';
import 'package:notas/ui/auth/login/view_models/login_viewmodel.dart';
import 'package:notas/ui/core/localization/applocalization.dart';
import 'package:notas/ui/core/themes/color_resources.dart';
import 'package:notas/ui/core/themes/dimensions.dart';
import 'package:notas/ui/core/themes/style.dart';
import 'package:notas/ui/core/ui/action_button.dart';
import 'package:notas/ui/core/ui/buttons/rounded_button.dart';
import 'package:notas/ui/core/ui/buttons/rounded_loading_button.dart';
import 'package:notas/ui/core/ui/pop_widget.dart';
import 'package:notas/ui/core/ui/text-form-field/custom_text_field.dart';
import 'package:notas/ui/core/ui/text/default_text.dart';
import 'package:notas/ui/themes/dimens.dart';
import 'package:notas/utils/images.dart';
import 'package:notas/utils/local_strings.dart';
import 'package:notas/utils/result.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.viewModel});

  final LoginViewModel viewModel;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();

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
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: ListenableBuilder(
        listenable: widget.viewModel.login,
        builder: (context, _) => SingleChildScrollView(
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: ColorResources.appBarColor,
                  image: DecorationImage(
                      alignment: Alignment.topCenter,
                      image: AssetImage(MyImages.login),
                      fit: BoxFit.fitWidth),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 140.0, bottom: 30.0),
                      child: Center(
                        child: Image.asset(MyImages.appLogo,
                            color: ColorResources.colorWhite, height: 60),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15.0, vertical: Dimensions.space20),
                      child: Form(
                        key: formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomTextField(
                              labelText: LocalStrings.email,
                              controller: widget.viewModel.usernameController,
                              onChanged: (value) {},
                              focusNode: widget.viewModel.emailFocusNode,
                              nextFocus: widget.viewModel.passwordFocusNode,
                              textInputType: TextInputType.emailAddress,
                              inputAction: TextInputAction.next,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return LocalStrings.fieldErrorMsg;
                                } else {
                                  return null;
                                }
                              },
                            ),
                            const SizedBox(height: Dimensions.space20),
                            CustomTextField(
                              labelText: LocalStrings.password,
                              controller: widget.viewModel.passwordController,
                              focusNode: widget.viewModel.passwordFocusNode,
                              onChanged: (value) {},
                              isShowSuffixIcon: true,
                              isPassword: true,
                              textInputType: TextInputType.text,
                              inputAction: TextInputAction.done,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return LocalStrings.fieldErrorMsg;
                                } else {
                                  return null;
                                }
                              },
                            ),
                            const SizedBox(height: Dimensions.space20),
                            /* Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    SizedBox(
                                      width: 25,
                                      height: 25,
                                      child: Checkbox(
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      Dimensions
                                                          .defaultRadius)),
                                          activeColor:
                                              ColorResources.primaryColor,
                                          checkColor: ColorResources.colorWhite,
                                          value: widget.viewModel.remember,
                                          side:
                                              WidgetStateBorderSide.resolveWith(
                                            (states) => BorderSide(
                                                width: 1.0,
                                                color: widget.viewModel.remember
                                                    ? ColorResources
                                                        .getTextFieldEnableBorder()
                                                    : ColorResources
                                                        .getTextFieldDisableBorder()),
                                          ),
                                          onChanged: (value) {
                                            widget.viewModel.changeRememberMe();
                                          }),
                                    ),
                                    const SizedBox(width: 8),
                                    DefaultText(
                                      text: LocalStrings.rememberMe,
                                      textColor: Theme.of(context)
                                          .textTheme
                                          .bodyMedium!
                                          .color!
                                          .withValues(alpha: 0.5),
                                    ),
                                  ],
                                ),
                                InkWell(
                                  onTap: () {
                                    //controller.clearTextField();
                                    // TODO: Go to forgot password screen
                                  },
                                  child: DefaultText(
                                    text: LocalStrings.forgotPassword,
                                    textColor: ColorResources.secondaryColor,
                                  ),
                                ),
                              ],
                            ), 
                            const SizedBox(height: Dimensions.space20),
                            */
                            widget.viewModel.login.running
                                ? const RoundedLoadingButton()
                                : RoundedButton(
                                    text: LocalStrings.signIn,
                                    press: () {
                                      widget.viewModel.login.execute();
                                      //context.go(Routes.home);
                                    },
                                  ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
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
