import 'package:flutter/material.dart';
import 'package:notas/ui/core/ui/bottom-sheet/custom_bottom_sheet.dart';
import 'package:notas/ui/core/ui/pop_widget.dart';
import 'package:notas/ui/home/view_models/home_viewmodel.dart';
import 'package:notas/ui/invoices/view_models/invoice_viewmodel.dart';
import 'package:notas/ui/invoices/widgets/add_invoice_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.viewModel,
    required this.invoiceViewModel,
  });

  final HomeViewModel viewModel;
  final InvoiceViewModel invoiceViewModel;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return PopWidget(
      nextRoute: '',
      child: SafeArea(
        child: ListenableBuilder(
          listenable: widget.viewModel,
          builder:
              (context, _) => Scaffold(
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                body: Container(),
                bottomNavigationBar: NavigationBar(
                  backgroundColor: Theme.of(context).primaryColor,
                  selectedIndex: widget.viewModel.selectedIndex,
                  onDestinationSelected:
                      (index) => {widget.viewModel.selectedIndex = index},
                  destinations: [
                    NavigationDestination(
                      selectedIcon: Icon(Icons.home),
                      icon: Icon(Icons.home_outlined),
                      label: 'Início',
                    ),
                    NavigationDestination(
                      selectedIcon: const Icon(Icons.description_outlined),
                      icon: const Icon(Icons.description),
                      label: 'Notas',
                    ),
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        color: Theme.of(context).secondaryHeaderColor,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          CustomBottomSheet(
                            isNeedPadding: true,
                            child: AddInvoiceScreen(
                              viewModel: widget.invoiceViewModel,
                            ),
                          ).customBottomSheet(context);
                        },
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.list),
                      onPressed: () {
                        // Add new transaction
                      },
                    ),
                    IconButton(
                      icon:
                          widget.viewModel.selectedIndex == 4
                              ? const Icon(Icons.drive_eta_outlined)
                              : const Icon(Icons.drive_eta),
                      onPressed: () {
                        widget.viewModel.selectedIndex = 4;
                      },
                    ),
                  ],
                ),
              ),
        ),
      ),
    );
  }
}
