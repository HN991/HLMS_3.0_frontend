import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AllCourseCard,
        AppColors,
        AppImageUrlModifier,
        AppImages,
        AppString,
        CompanyProvider,
        Course,
        CourseModel,
        CourseProvider,
        EnrolApi,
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

  Future<Map<String, dynamic>> _fetchCourseDetails(
      BuildContext context, dynamic courseData) async {
    int? lessonCount;
    String? hasCertificate;

    if (courseData is Course) {
      lessonCount = courseData.lessonCount;
      hasCertificate = courseData.hasCertificate;
    } else if (courseData is CourseModel) {
      final companyCourseProvider =
          Provider.of<CompanyProvider>(context, listen: false);
      lessonCount =
          await _fetchLessonCount(companyCourseProvider, courseData.id);
      hasCertificate =
          await _fetchCertificateInfo(companyCourseProvider, courseData.id);
    }

    return {
      'lessonCount': lessonCount,
      'hasCertificate': hasCertificate,
    };
  }

  Future<int?> _fetchLessonCount(
      CompanyProvider companyCourseProvider, int courseId) async {
    int lessonCount = 0;

    await companyCourseProvider.fetchCompanyData();
    if (companyCourseProvider.allCourses.isNotEmpty) {
      for (final course in companyCourseProvider.allCourses) {
        if (course.id == courseId) {
          lessonCount = course.lessonCount!;
          break;
        }
      }
    }
    return lessonCount;
  }

  Future<String?> _fetchCertificateInfo(
      CompanyProvider companyCourseProvider, int courseId) async {
    String hasCertificate = 'No';

    await companyCourseProvider.fetchCompanyData();
    if (companyCourseProvider.allCourses.isNotEmpty) {
      for (final course in companyCourseProvider.allCourses) {
        if (course.id == courseId) {
          hasCertificate = course.hasCertificate!;
          break;
        }
      }
    }
    return hasCertificate;
  }

  Future<void> _enrolInCourse(BuildContext context, int courseId) async {
    final courseEnrolProvider =
        Provider.of<EnrolProvider>(context, listen: false);

    await courseEnrolProvider.fetchEnrolData(
        api: EnrolApi.enrolSelfEnrolUser, courseId: courseId, forceFetch: true);
  }

  @override
  Widget build(BuildContext context) {
    final String? fullname = _getFullName(courseData);
    final int courseId = _getCourseId(courseData);
    final String? courseImgUrl =
        _getCourseImgUrl(courseData, token, courseProvider);

    return FutureBuilder<Map<String, dynamic>>(
      future: _fetchCourseDetails(context, courseData),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        final data = snapshot.data;
        final int? lessonCount = data?['lessonCount'];
        final String? hasCertificate = data?['hasCertificate'];

        String? buttonTextValue;
        Color? buttonBackground;
        Color? buttonTextFontColor;
        bool isButtonDisabled = false;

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
              if (courseData is Course) {
                if (courseData.enrolTypes != null &&
                    courseData.enrolTypes.isNotEmpty) {
                  if (courseData.enrolTypes.contains('self')) {
                    buttonTextValue = AppString.enrol;
                    buttonBackground = AppColors.chromeYellow;
                    buttonTextFontColor = AppColors.spaceCadet;
                  } else {
                    buttonTextValue = AppString.permissionRequired;
                    buttonBackground = AppColors.antiflashWhite;
                    buttonTextFontColor = AppColors.spaceCadet;
                    isButtonDisabled = true;
                  }
                }
              }
              if (courseData is CourseModel) {
                if (courseData.enrollmentmethods != null &&
                    courseData.enrollmentmethods.isNotEmpty) {
                  if (courseData.enrollmentmethods.contains('self')) {
                    buttonTextValue = AppString.enrol;
                    buttonBackground = AppColors.chromeYellow;
                    buttonTextFontColor = AppColors.spaceCadet;
                  } else {
                    buttonTextValue = AppString.permissionRequired;
                    buttonBackground = AppColors.antiflashWhite;
                    buttonTextFontColor = AppColors.spaceCadet;
                    isButtonDisabled = true;
                  }
                }
              }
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
          imageUrl: courseImgUrl ?? AppImages.courseBanner,
          onPressed: isButtonDisabled
              ? null
              : () async {
                  if (buttonTextValue == AppString.enrol) {
                    await _enrolInCourse(context, courseId);
                  }
                  onPressed(courseId, fullname);
                },
          buttonTextValue: buttonTextValue ?? AppString.getStarted,
          buttonBackground: buttonBackground ?? AppColors.antiflashWhite,
          buttonTextFontColor: buttonTextFontColor ?? AppColors.spaceCadet,
          lessonCount: lessonCount != null ? lessonCount.toString() : '',
          hasCertificate: hasCertificate ?? 'No',
        );
      },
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
            courseData.overviewfiles!.first.fileurl, token ?? '');
      } else {
        courseImgUrl = null;
      }
    } else if (courseData is Course && courseData.courseimage != null) {
      courseImgUrl =
          AppImageUrlModifier.modifyUrl(courseData.courseimage!, token ?? '');
    } else {
      courseImgUrl = null;
    }
    return courseImgUrl;
  }
}
