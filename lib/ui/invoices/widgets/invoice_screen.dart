import 'package:flutter/material.dart';
import 'package:notas/ui/core/ui/buttons/rounded_button.dart';
import 'package:notas/ui/core/ui/text-form-field/custom_date_form_field.dart';
import 'package:notas/ui/core/ui/text-form-field/custom_text_field.dart';
import 'package:notas/ui/invoices/view_models/invoice_viewmodel.dart';
import 'package:notas/ui/core/ui/themes/dimens.dart';
import 'package:notas/utils/numeric_input_formatter.dart';
import 'package:notas/utils/date_converter.dart';
import 'package:notas/utils/local_strings.dart';
import 'package:flutter/services.dart';

class InvoiceScreen extends StatefulWidget {
  final InvoiceViewModel viewModel;

  const InvoiceScreen({super.key, required this.viewModel});

  @override
  State<InvoiceScreen> createState() => _InvoiceScreenState();
}

class _InvoiceScreenState extends State<InvoiceScreen> {
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(widget.viewModel.valueFocusNode);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: 100,
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(Dimensions.space10),
                  topRight: Radius.circular(Dimensions.space10),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(Dimensions.space20),
                child: TextFormField(
                  controller: widget.viewModel.valueController,
                  focusNode: widget.viewModel.valueFocusNode,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.right,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    //NumericInputFormatter(),
                  ],
                  style: TextStyle(color: Colors.white, fontSize: 40),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    hintText: 'R\$ 0,00',
                    hintStyle: TextStyle(color: Colors.white, fontSize: 40),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(Dimensions.space15),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    CustomTextField(
                      labelText: 'Número',
                      controller: widget.viewModel.numberController,
                      onChanged: (value) {},
                      focusNode: widget.viewModel.numberFocusNode,
                      nextFocus: widget.viewModel.dateFocusNode,
                      textInputType: TextInputType.number,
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
                    CustomDateFormField(
                      labelText: 'Data',
                      onChanged: (DateTime? value) {
                        widget.viewModel.dateController.text =
                            value != null
                                ? DateConverter.formatDate(value)
                                : '';
                      },
                    ),
                    const SizedBox(height: Dimensions.space20),
                    CustomTextField(
                      labelText: 'Local',
                      controller: widget.viewModel.placeController,
                      onChanged: (value) {},
                      focusNode: widget.viewModel.placeFocusNode,
                      nextFocus: widget.viewModel.categoryFocusNode,
                      textInputType: TextInputType.text,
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
                      labelText: 'Categoria',
                      controller: widget.viewModel.categoryController,
                      onChanged: (value) {},
                      focusNode: widget.viewModel.categoryFocusNode,
                      nextFocus: null,
                      textInputType: TextInputType.text,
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
                    RoundedButton(text: 'Salvar', press: () {}),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
