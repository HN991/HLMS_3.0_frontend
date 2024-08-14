import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppResponsive, GoToPreviousModule, AppColors;

class GoToPreviousModulePage extends StatelessWidget {
  final String? fullName;

  const GoToPreviousModulePage({super.key, this.fullName});

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        // border: Border.all(width: 1),
        color: AppColors.white,
        boxShadow: const [
          BoxShadow(
            color: AppColors.grey,
            blurRadius: 15,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        children: [
          if (!AppResponsive.isMobile(context))
            //back arrow
            Expanded(
              child: Container(
                // margin: const EdgeInsets.all(10),
                color: AppColors.white,
                // height: 100,
                child: Center(
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      size: 30,
                    ),
                    onPressed: () {},
                  ),
                ),
              ),
            ),
          //previos module info
          Expanded(
            flex: 20,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.blue,
              ),
              height: 122,
              child: GoToPreviousModule(
                fullName: fullName,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
