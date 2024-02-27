import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart' show AppColors, AppText;

class DefaultButton extends StatelessWidget {
  final String txtName;
  final Color textColor;
  final Color btnColor;
  final double btnPadding;
  final  void onPressed;
  const DefaultButton({
    super.key,
    required this.txtName,
    this.textColor = AppColors.white,
    this.btnColor = AppColors.blue,
    required this.btnPadding,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: btnPadding,
      ),
      child: ElevatedButton(
        onPressed: () {
          onPressed;
        },
        style: TextButton.styleFrom(
            backgroundColor: btnColor,
            elevation: 2,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(100))),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Text(
                txtName,
                style: AppText.title_16_5.copyWith(
                  color: textColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
