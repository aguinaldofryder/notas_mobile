import 'package:flutter/material.dart';
import 'package:notas/ui/core/ui/themes/colors.dart';
import 'package:notas/ui/core/ui/themes/dimens.dart';

class CustomBottomSheet {
  final Widget child;
  bool isNeedMargin;
  bool isNeedPadding;
  final VoidCallback? voidCallback;

  CustomBottomSheet({
    required this.child,
    this.isNeedMargin = true,
    this.isNeedPadding = true,
    this.voidCallback,
  });

  void customBottomSheet(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: ColorResources.transparentColor,
      context: context,
      builder:
          (BuildContext context) => SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: AnimatedPadding(
              padding: EdgeInsets.all(0),
              duration: const Duration(milliseconds: 50),
              curve: Curves.decelerate,
              child: Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(Dimensions.space15),
                    topRight: Radius.circular(Dimensions.space15),
                  ),
                ),
                child:child,
              ),
            ),
          ),
    ).then((value) => voidCallback);
  }
}
