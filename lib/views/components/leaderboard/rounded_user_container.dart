import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppImages,
        AppResponsive,
        AppString,
        AppText,
        Avatar,
        LeaderboardProvider,
        LeaderboardResponsive,
        RoundedXpContainer,
        UserFullName;

class RoundedUserContainer extends StatefulWidget {
  final double roundedUserContainerWidth;
  final String? userId;
  final String fullName;
  final bool showArrow;
  final double xpContainerLeftPosition;
  final double roundedUserContainerBottomPadding;
  final int xpValue;
  final String userImageURL;
  final Color? specialBackgoundColor;
  final int? originalIndex; // Store the original index of the user
  final VoidCallback? onUserItemClick;
  final bool? applyHoverEffect;

  const RoundedUserContainer({
    super.key,
    required this.roundedUserContainerWidth,
    required this.fullName,
    required this.showArrow,
    required this.xpContainerLeftPosition,
    required this.roundedUserContainerBottomPadding,
    required this.xpValue,
    required this.userImageURL,
    this.specialBackgoundColor,
    this.originalIndex,
    this.onUserItemClick,
    this.applyHoverEffect,
    this.userId,
  });

  @override
  State<RoundedUserContainer> createState() => _RoundedUserContainerState();
}

class _RoundedUserContainerState extends State<RoundedUserContainer> {
  Color _roundedContainerBorderColor = AppColors.lavanderLight;

  @override
  Widget build(BuildContext context) {
    final ratingsProvider =
        Provider.of<LeaderboardProvider>(context, listen: false);

    final loggedUserId = ratingsProvider.getUserId();

    bool isLoggedUser = widget.userId == loggedUserId;

    bool isMobileTab = AppResponsive.isMobile(context) ||
        AppCustomResponsive.isTabletSmall(context);

    final double roundedUserContainerLeftPadding =
        LeaderboardResponsive().getRoundedUserContainerLeftPadding(context);

    return Align(
      alignment: AlignmentDirectional.center,
      child: Padding(
        padding: EdgeInsets.only(
            left: roundedUserContainerLeftPadding,
            bottom: widget.roundedUserContainerBottomPadding),
        child: widget.applyHoverEffect != null
            ? MouseRegion(
                cursor: SystemMouseCursors.click,
                onEnter: (_) {
                  setState(() {
                    _roundedContainerBorderColor = AppColors.dodgerBlue;
                  });
                },
                onExit: (_) {
                  setState(() {
                    _roundedContainerBorderColor = AppColors.lavanderLight;
                  });
                },
                child: widget.onUserItemClick != null
                    ? InkWell(
                        onTap: widget.onUserItemClick,
                        child: buildRoundedUserContainer(
                            isLoggedUser, isMobileTab),
                      )
                    : buildRoundedUserContainer(isLoggedUser, isMobileTab),
              )
            : buildRoundedUserContainer(isLoggedUser, isMobileTab),
      ),
    );
  }

  Container buildRoundedUserContainer(bool isLoggedUser, isMobileTab) {
    return Container(
      width: widget.roundedUserContainerWidth,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100.0),
        color: isLoggedUser
            ? widget.specialBackgoundColor ?? AppColors.transparent
            : AppColors.white,
        border: Border(
          top: BorderSide(
            color: _roundedContainerBorderColor,
            width: 1.0,
          ),
          bottom: BorderSide(
            color: _roundedContainerBorderColor,
            width: 1.0,
          ),
          right: BorderSide(
            color: _roundedContainerBorderColor,
            width: 1.0,
          ),
        ),
      ),
      child: Stack(
        children: [
          if (isLoggedUser)
            Avatar(
              imgUrl: widget.userImageURL,
              size: !isMobileTab ? 56.0 : 40.0,
              showBorder: true,
              avatarBorderWidth: 1.0,
              avatarBorderColor: AppColors.ceruleanBlue,
              bgColor: AppColors.lavanderLight,
            ),
          if (!isLoggedUser)
            Avatar(
              imgUrl: widget.userImageURL,
              size: !isMobileTab ? 56.0 : 40.0,
              bgColor: AppColors.titanWhite,
            ),
          Positioned(
            top: isLoggedUser
                ? !isMobileTab
                    ? 10.0
                    : 5.0
                : !isMobileTab
                    ? 16.0
                    : 10.0,
            left: 65.0,
            child: SizedBox(
              width: LeaderboardResponsive().getUserFullNameWidth(context),
              child: UserFullName(
                userFullName: widget.fullName,
                fullNameColor: AppColors.spaceCadet,
                fontStyle: isLoggedUser
                    ? !isMobileTab
                        ? AppText.title_14_8
                        : AppText.title_13_8
                    : !isMobileTab
                        ? AppText.title_16_8
                        : AppText.title_13_8,
                textAlignment: TextAlign.start,
              ),
            ),
          ),
          if (isLoggedUser)
            Positioned(
              top: !isMobileTab ? 30.0 : 22.0,
              left: 65.0,
              child: Text(
                AppString.you,
                style: !isMobileTab
                    ? AppText.title_12_3.copyWith(
                        color: AppColors.bodyText,
                      )
                    : AppText.title_11_3.copyWith(
                        color: AppColors.bodyText,
                      ),
              ),
            ),
          if (!(AppCustomResponsive.isTabletSmall(context) ||
              AppCustomResponsive.isMobileLarge(context) ||
              AppCustomResponsive.isMobileMedium(context) ||
              AppCustomResponsive.isMobileSmall(context)))
            Positioned(
                top: 12.0,
                left: widget.xpContainerLeftPosition,
                child: RoundedXpContainer(
                  xpContainerHeight: 32.0,
                  xpContainerWidth: 84.0,
                  xpValue: widget.xpValue,
                  flashIconUrl: AppImages.flashGradient,
                  xpFontStyle: AppText.title_14_6,
                  xpContainerColor: AppColors.spaceCadet,
                )),
          if (!(AppCustomResponsive.isTabletSmall(context) ||
              AppCustomResponsive.isMobileLarge(context) ||
              AppCustomResponsive.isMobileMedium(context) ||
              AppCustomResponsive.isMobileSmall(context)))
            // Write logic to determine whether to show an up or down arrow
            if (widget.showArrow)
              Positioned(
                top: 10.0,
                left: LeaderboardResponsive().getShowArrowLeftPosition(context),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100.0),
                  child: Image.asset(
                    AppImages.upArrow,
                    // Image.asset(
                    //   widget.originalIndex == 1 ||
                    //           widget.originalIndex == 3 ||
                    //           widget.originalIndex == 6 ||
                    //           widget.originalIndex == 8
                    //       ? AppImages.downArrow
                    //       : AppImages.upArrow,
                    fit: BoxFit.fill,
                    height: 35.0,
                    width: 35.0,
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
