import 'package:flutter/material.dart';
import 'package:notas/ui/core/ui/buttons/rounded_button.dart';
import 'package:notas/ui/core/ui/text-form-field/custom_amount_text_field.dart';
import 'package:notas/ui/core/ui/text-form-field/custom_date_form_field.dart';
import 'package:notas/ui/core/ui/text-form-field/custom_numeric_text_field%20copy.dart';
import 'package:notas/ui/core/ui/text-form-field/custom_text_field.dart';
import 'package:notas/ui/core/ui/text/text_icon.dart';
import 'package:notas/ui/invoices/view_models/invoice_viewmodel.dart';
import 'package:notas/ui/core/ui/themes/colors.dart';
import 'package:notas/ui/core/ui/themes/dimens.dart';
import 'package:notas/ui/core/ui/themes/style.dart';
import 'package:notas/utils/date_converter.dart';
import 'package:notas/utils/local_strings.dart';

class AddInvoiceScreen extends StatefulWidget {
  final InvoiceViewModel viewModel;

  const AddInvoiceScreen({super.key, required this.viewModel});

  @override
  State<AddInvoiceScreen> createState() => _AddInvoiceScreenState();
}

class _AddInvoiceScreenState extends State<AddInvoiceScreen> {
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(widget.viewModel.numberFocusNode);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            /* Container(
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
                    CurrencyInputFormatter(),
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
            ), */
            Padding(
              padding: const EdgeInsets.all(Dimensions.space15),
              child: Form(
                key: formKey,
                child: Column(
                  spacing: Dimensions.space15,
                  children: [
                    Row(
                      spacing: Dimensions.space15,
                      children: [
                        Flexible(
                          child: CustomNumericTextField(
                            labelText: 'Número',
                            controller: widget.viewModel.numberController,
                            onChanged: (value) {},
                            focusNode: widget.viewModel.numberFocusNode,
                            nextFocus:widget.viewModel.dateFocusNode,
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
                        ),
                        Flexible(
                          child: CustomNumericTextField(
                            labelText: 'Série',
                            controller: widget.viewModel.seriesController,
                            onChanged: (value) {},
                            focusNode: widget.viewModel.seriesFocusNode,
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
                        ),
                      ],
                    ),
                    CustomDateFormField(
                      labelText: 'Data',
                      onChanged: (DateTime? value) {
                        widget.viewModel.dateController.text =
                            value != null
                                ? DateConverter.formatDate(value)
                                : '';
                      },
                    ),
                    CustomTextField(
                      labelText: 'Local',
                      hintText: 'Local da compra',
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
                    Container(
                      padding: const EdgeInsets.all(Dimensions.space15),
                      decoration: BoxDecoration(
                        border: Border.all(color: ColorResources.blueGreyColor),
                        borderRadius: BorderRadius.circular(Dimensions.space10),
                      ),
                      child: Column(
                        spacing: Dimensions.space15,
                        children: [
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
                          CustomAmountTextField(
                            hintText: 'Valor',
                            controller: widget.viewModel.valueController,
                            currency: '\$',
                            onChanged: (value) {
                              return;
                            },
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      child: TextIcon(
                        text: 'Adicionar mais um item',
                        textStyle: regularDefault.copyWith(
                          color: ColorResources.secondaryColor,
                        ),
                        alignment: MainAxisAlignment.start,
                        icon: Icons.add_circle_outline_rounded,
                        iconSize: 20,
                      ),
                    ),
                    CustomNumericTextField(
                      labelText: 'KM do veículo',
                      controller: widget.viewModel.kmController,
                      onChanged: (value) {},
                      focusNode: widget.viewModel.kmFocusNode,
                      nextFocus: null,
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
                    CustomTextField(
                      labelText: 'Observações',
                      controller: widget.viewModel.noteController,
                      focusNode: widget.viewModel.noteFocusNode,
                      textInputType: TextInputType.multiline,
                      maxLines: 4,
                      onChanged: (value) {
                        return;
                      },
                    ),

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
