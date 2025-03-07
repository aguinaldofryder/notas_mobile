import 'package:flutter/material.dart';
import 'package:notas/ui/core/themes/color_resources.dart';
import 'package:notas/ui/core/themes/dimensions.dart';
import 'package:notas/ui/core/themes/style.dart';

class LabelText extends StatelessWidget {
  final bool isRequired;
  final String text;
  final TextAlign? textAlign;

  const LabelText({
    super.key,
    required this.text,
    this.textAlign,
    this.isRequired = false,
  });

  @override
  Widget build(BuildContext context) {
    return isRequired
        ? Row(
            children: [
              Text(
                text,
                textAlign: textAlign,
                style: regularDefault.copyWith(
                    color: Theme.of(context).textTheme.bodyMedium!.color),
              ),
              const SizedBox(
                width: 2,
              ),
              Text(
                '*',
                style: semiBoldDefault.copyWith(color: ColorResources.colorRed),
              )
            ],
          )
        : Text(
            text,
            textAlign: textAlign,
            style: regularDefault.copyWith(
                color: Theme.of(context).hintColor,
                fontSize: Dimensions.fontSmall),
          );
  }
}
