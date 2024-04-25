import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart' show AppColors, AppText;

class DefaultTextField extends StatelessWidget {
  final TextEditingController textEditingController;
  final String fieldName;
  final bool obscure;
  final double padding;
  const DefaultTextField({
    super.key,
    required this.fieldName,
    this.padding = 0,
    this.obscure = false,
    required this.textEditingController,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: padding),
      child: TextField(
        controller: textEditingController,
        obscureText: obscure,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
          ),
          fillColor:
              AppColors.antiflashWhite, // Replace with your desired color
          filled: false,
          enabledBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(15),
            ),
            borderSide: BorderSide(
              color: AppColors.grey,
              width: 0.5,
              style: BorderStyle.solid,
              strokeAlign: BorderSide.strokeAlignInside,
            ),
          ),
          focusedBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(15),
            ),
            borderSide: BorderSide(
              color: AppColors.grey,
              width: 0.8,
              style: BorderStyle.solid,
              strokeAlign: BorderSide.strokeAlignInside,
            ),
          ),
          labelStyle: AppText.title_16_5.copyWith(
            color: AppColors.darkGrey,
          ),
          labelText: fieldName,
        ),
      ),

      // child: TextField(
      //   decoration: InputDecoration(
      //     hintText: fieldName,
      //     enabledBorder: const OutlineInputBorder(
      //       borderRadius: BorderRadius.all(Radius.circular(30)),
      //       borderSide: BorderSide(
      //         color: AppColors.antiflashWhite,
      //         width: 2,
      //         style: BorderStyle.solid,
      //         strokeAlign: BorderSide.strokeAlignInside,
      //       ),
      //     ),
      //     focusedBorder: const OutlineInputBorder(
      //       borderRadius: BorderRadius.all(Radius.circular(30)),
      //       borderSide: BorderSide(
      //         color: AppColors.antiflashWhite,
      //         width: 3,
      //         style: BorderStyle.solid,
      //         strokeAlign: BorderSide.strokeAlignInside,
      //       ),
      //     ),
      //   ),
      // ),
    );
  }
}
