import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppText, AppString;

class GoToPreviousModule extends StatelessWidget {
  const GoToPreviousModule({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        //course info
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Text(
              //   'MODULE 12',
              //   style: TextStyle(
              //     fontSize: 14,
              //     fontWeight: FontWeight.w400,
              //     color: Colors.white,
              //   ),
              // ),
              const SizedBox(
                height: 15,
              ),
              Text('Catcher',
                  style: AppText.title_18_7.copyWith(color: AppColors.white)),
              const SizedBox(
                height: 5,
              ),
              Expanded(
                child: Text(
                  'Common Problems Associated with Distributed Databases',
                  style: AppText.title_16_4.copyWith(color: AppColors.white),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        //chat btton
        Container(
          margin: const EdgeInsets.only(top: 40),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: AppColors.white,
          ),
          width: 120,
          height: 46,
          child: Align(
            alignment: Alignment.bottomRight,
            child: InkWell(
              onTap: () => {},
              child: Center(
                child: Text(AppString.chat,
                    style: AppText.title_16_5.copyWith(color: AppColors.blue)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
