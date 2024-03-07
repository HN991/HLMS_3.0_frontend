import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppResponsive, AppColors, AppString, AppText;

class GoToNextModule extends StatelessWidget {
  const GoToNextModule({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppResponsive.isDesktop(context)
          ? const EdgeInsets.symmetric(horizontal: 40.0)
          : const EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: AppResponsive.isDesktop(context)
            ? MainAxisAlignment.spaceBetween
            : MainAxisAlignment.spaceAround,
        children: [
          //previous buttons
          Container(
            height: 50,
            width: AppResponsive.isDesktop(context) ? 150 : 50,
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 8,
            ),
            // margin: const EdgeInsets.only(top: 20),
            decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(30)),
            child: Center(
              child: InkWell(
                onTap: () => {},
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: .0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (!AppResponsive.isMobile(context))
                        Text(
                          AppString.previous,
                          style: AppText.title_16_8.copyWith(
                            color: AppColors.black,
                          ),
                        ),
                      if (AppResponsive.isMobile(context))
                        const Icon(
                          Icons.arrow_back,
                          color: AppColors.black,
                          size: 20,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          //mark as done button and Next module button
          Row(
            children: [
              //mark as done button
              Container(
                height: 50,
                width: 170,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                // margin: const EdgeInsets.only(top: 20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: AppColors.grey),
                ),
                child: Center(
                  child: InkWell(
                    onTap: () => {},
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.done,
                            color: AppColors.grey,
                            size: 20,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Text(
                            AppString.markAsDone,
                            style: AppText.title_16_8.copyWith(
                              color: AppColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              //Next module button
              const SizedBox(
                width: 15,
              ),
              Container(
                height: 50,
                width: AppResponsive.isDesktop(context) ? 150 : 50,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                // margin: const EdgeInsets.only(top: 20),
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(30)),
                child: Center(
                  child: InkWell(
                    onTap: () => {},
                    child: Padding(
                      padding: AppResponsive.isDesktop(context)
                          ? const EdgeInsets.symmetric(horizontal: 10.0)
                          : const EdgeInsets.all(0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (!AppResponsive.isMobile(context))
                            Text(
                              AppString.next,
                              style: AppText.title_16_8.copyWith(
                                color: AppColors.black,
                              ),
                            ),
                          if (AppResponsive.isMobile(context))
                            const Icon(
                              Icons.arrow_forward,
                              color: AppColors.black,
                              size: 20,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
