import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:notas/data/repositories/auth/auth_repository.dart';
import 'package:notas/routing/routes.dart';
import 'package:notas/ui/auth/login/view_models/login_viewmodel.dart';
import 'package:notas/ui/auth/login/widgets/login_screen.dart';
import 'package:notas/ui/home/view_models/home_viewmodel.dart';
import 'package:notas/ui/home/widgets/home_screen.dart';
import 'package:notas/ui/invoices/view_models/invoice_viewmodel.dart';
import 'package:provider/provider.dart';

GoRouter router(AuthRepository authRepository) => GoRouter(
  initialLocation: Routes.home,
  debugLogDiagnostics: true,
  redirect: _redirect,
  refreshListenable: authRepository,
  routes: [
    GoRoute(
      path: Routes.login,
      builder: (context, state) {
        return LoginScreen(
          viewModel: LoginViewModel(authRepository: context.read()),
        );
      },
    ),
    GoRoute(
      path: Routes.home,
      builder: (context, state) {
        final viewModel = HomeViewModel();
        final invoiceViewModel = InvoiceViewModel(context.read());
        return HomeScreen(
          viewModel: viewModel,
          invoiceViewModel: invoiceViewModel,
        );
      },
    ),
  ],
);

Future<String?> _redirect(BuildContext context, GoRouterState state) async {
  // se o usuário não estiver logado, ele precisará fazer login.
  final loggedIn = await context.read<AuthRepository>().isAuthenticated;
  final loggingIn = state.matchedLocation == Routes.login;
  if (!loggedIn) {
    return Routes.login;
  }

  // se o usuário estiver logado, mas ainda na página de login, redirecione-o
  // para a página inicial.
  if (loggingIn) {
    return Routes.home;
  }

  // não há necessidade de redirecionar.
  return null;
}
