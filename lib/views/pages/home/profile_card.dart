import 'package:flutter/material.dart';
import 'package:hslms/views/components/home/profile_card/profile_pic.dart';
import 'package:hslms/views/components/home/profile_card/user_full_name.dart';
import 'package:hslms/views/components/home/profile_card/user_progress_bar.dart';
import 'package:hslms/views/components/home/profile_card/user_rank.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        //user profile pic custom widget
        ProfilePic(),
        // user first name custom widget
        UserFullName(userFullName: "Nuwan Hasanka"),
        // //user Rank custom widget
        UserRank(),
        // //user progress bar
        UserProgressBar(),
        // //show earned badges for mobile
        // if (Responsive.isMobile(context)) const EarnedBadges()
      ],
    );
  }
  // child:
}
