import 'package:hslms/data/providers/notification_provider.dart';
import 'package:hslms/data/sample_data/providers/notification_provider_sample.dart';
import 'package:hslms/data/services/implementation/notification_service_impl.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        BadgeProvider,
        BadgeServiceImpl,
        CompanyProvider,
        CompanyServiceImpl,
        CompletionProvider,
        CompletionServiceImpl,
        CourseProvider,
        CourseServiceImpl,
        EnrolProvider,
        EnrolServiceImpl,
        GetstreamProvider,
        GetstreamServiceImpl,
        GradebookProvider,
        GradebookServiceImpl,
        LeaderboardProvider,
        LeaderboardServiceImpl,
        LearningPathProvider,
        LearningPathServiceImpl,
        QuizMainProvider,
        QuizServiceImpl,
        QuizSubProvider,
        SocialPostProvider,
        SocialwallProvider,
        SocialwallServiceImpl,
        UserProgressProvider,
        UserProgressServiceImpl,
        UserProvider,
        UserServiceImpl;

class AppProviders {
  static List<ChangeNotifierProvider> getAppProviders() {
    return [
      ChangeNotifierProvider<CompanyProvider>(
        create: (_) => CompanyProvider(CompanyServiceImpl()),
      ),
      ChangeNotifierProvider<CourseProvider>(
        create: (_) => CourseProvider(CourseServiceImpl()),
      ),
      ChangeNotifierProvider<EnrolProvider>(
        create: (_) => EnrolProvider(EnrolServiceImpl()),
      ),
      ChangeNotifierProvider<UserProvider>(
        create: (_) => UserProvider(UserServiceImpl()),
      ),
      ChangeNotifierProvider<BadgeProvider>(
        create: (_) => BadgeProvider(BadgeServiceImpl()),
      ),
      ChangeNotifierProvider<CompletionProvider>(
        create: (_) => CompletionProvider(CompletionServiceImpl()),
      ),
      ChangeNotifierProvider<GradebookProvider>(
          create: (_) => GradebookProvider(GradebookServiceImpl())),
      ChangeNotifierProvider<QuizMainProvider>(
        create: (_) => QuizMainProvider(QuizServiceImpl()),
      ),
      ChangeNotifierProvider<QuizSubProvider>(
        create: (_) => QuizSubProvider(QuizServiceImpl()),
      ),
      ChangeNotifierProvider<LeaderboardProvider>(
        create: (_) => LeaderboardProvider(LeaderboardServiceImpl()),
      ),
      ChangeNotifierProvider<UserProgressProvider>(
        create: (_) => UserProgressProvider(UserProgressServiceImpl()),
      ),
      ChangeNotifierProvider<SocialPostProvider>(
        create: (_) => SocialPostProvider(),
      ),
      ChangeNotifierProvider<SocialwallProvider>(
        create: (_) => SocialwallProvider(SocialwallServiceImpl()),
      ),
      ChangeNotifierProvider<NotificationProvider>(
        create: (_) => NotificationProvider(NotificationServiceImpl()),
      ),
      ChangeNotifierProvider<NotificationProviderSample>(
        create: (_) => NotificationProviderSample(),
      ),
      ChangeNotifierProvider<LearningPathProvider>(
        create: (_) => LearningPathProvider(LearningPathServiceImpl()),
      ),
      ChangeNotifierProvider<GetstreamProvider>(
        create: (_) => GetstreamProvider(GetstreamServiceImpl()),
      ),
    ];
  }
}
