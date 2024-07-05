import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AllCourseCard,
        AppColors,
        AppImageUrlModifier,
        AppString,
        Course,
        CourseModel,
        CourseProvider,
        EnrolModel,
        EnrolProvider;

class CourseCardPage extends StatelessWidget {
  final dynamic courseData;
  final void Function(int, String?) onPressed;
  final String? token;
  final EnrolProvider? enrolProvider;
  final CourseProvider? courseProvider;

  const CourseCardPage({
    Key? key,
    required this.courseData,
    required this.onPressed,
    this.token,
    this.courseProvider,
    this.enrolProvider,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final String? fullname = _getFullName(courseData);
    final int courseId = _getCourseId(courseData);
    final String? courseImgUrl =
        _getCourseImgUrl(courseData, token, courseProvider);
    final String? buttonTextValue;
    final Color? buttonBackground;
    final Color? buttonTextFontColor;

    if ((courseData is CourseModel) || (courseData is Course)) {
      if (enrolProvider != null && enrolProvider!.enrols.isNotEmpty) {
        EnrolModel? matchingCourseEnrol;
        for (final enrol in enrolProvider!.enrols) {
          if (enrol.id == courseData.id) {
            matchingCourseEnrol = enrol;
            break;
          }
        }
        if (matchingCourseEnrol != null) {
          if (matchingCourseEnrol.progress == 100) {
            buttonTextValue = AppString.completed;
            buttonBackground = AppColors.greenTeal;
            buttonTextFontColor = AppColors.white;
          } else {
            buttonTextValue = AppString.continues;
            buttonBackground = AppColors.blue;
            buttonTextFontColor = AppColors.white;
          }
        } else {
          buttonTextValue = AppString.getStarted;
          buttonBackground = AppColors.antiflashWhite;
          buttonTextFontColor = AppColors.spaceCadet;
        }
      } else {
        buttonTextValue = AppString.getStarted;
        buttonBackground = AppColors.antiflashWhite;
        buttonTextFontColor = AppColors.spaceCadet;
      }
    } else {
      buttonTextValue = null;
      buttonBackground = null;
      buttonTextFontColor = null;
    }

    return AllCourseCard(
      fullname: fullname ?? 'Course Name',
      imageUrl:
          courseImgUrl ?? 'https://i.postimg.cc/bvm0fZtM/course-banner.jpg',
      onPressed: () => onPressed(courseId, fullname),
      buttonTextValue: buttonTextValue ?? AppString.getStarted,
      buttonBackground: buttonBackground ?? AppColors.antiflashWhite,
      buttonTextFontColor: buttonTextFontColor ?? AppColors.spaceCadet,
    );
  }

  String? _getFullName(dynamic data) {
    if ((courseData is CourseModel) || (courseData is Course)) {
      return data.fullname;
    }
    return null;
  }

  int _getCourseId(dynamic data) {
    if ((courseData is CourseModel) || (courseData is Course)) {
      return data.id;
    }
    return 0;
  }

  String? _getCourseImgUrl(
      dynamic courseData, String? token, CourseProvider? courseProvider) {
    String? courseImgUrl;
    if (courseData is CourseModel) {
      if (courseData.overviewfiles != null &&
          courseData.overviewfiles!.isNotEmpty) {
        courseImgUrl = AppImageUrlModifier.modifyUrl(
          courseData.overviewfiles!.first.fileurl,
          token ?? '',
        );
      } else {
        courseImgUrl = null;
      }
    } else if (courseData is Course && courseData.courseimage != null) {
      courseImgUrl = AppImageUrlModifier.modifyUrl(
        courseData.courseimage!,
        token ?? '',
      );
    } else {
      courseImgUrl = null;
    }
    return courseImgUrl;
  }
}
