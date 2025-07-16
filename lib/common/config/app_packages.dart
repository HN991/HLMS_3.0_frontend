// File paths should be placed under the correct folder by considering the first letter of each file name

// Third-party package imports
export 'package:avatar_glow/avatar_glow.dart';
export 'package:step_progress_indicator/step_progress_indicator.dart';
export 'package:flutter_svg/flutter_svg.dart';
export 'package:intl/intl.dart';
export 'package:percent_indicator/percent_indicator.dart';
export 'package:sliver_tools/sliver_tools.dart';
export 'package:video_player/video_player.dart';
export 'package:shared_preferences/shared_preferences.dart';
export 'package:group_button/group_button.dart';
export 'package:flutter_html/flutter_html.dart'
    hide Content; // since both course model & this package contain
export 'package:scrollable_clean_calendar/controllers/clean_calendar_controller.dart';
export 'package:scrollable_clean_calendar/scrollable_clean_calendar.dart';
export 'package:scrollable_clean_calendar/utils/enums.dart';
export 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
export 'package:number_paginator/number_paginator.dart';
export 'package:time_remaining/time_remaining.dart';

// Project-specific imports
// -------------------common main folder-------------------
// --components sub folder--
export 'package:hslms/common/components/avatar.dart';
export 'package:hslms/common/components/badge_details.dart';
export 'package:hslms/common/components/badge_image.dart';
export 'package:hslms/common/components/badge_percentage.dart';
export 'package:hslms/common/components/coins.dart';
export 'package:hslms/common/components/completed_and_repass.dart';
export 'package:hslms/common/components/countdown_timer.dart';
export 'package:hslms/common/components/continue_and_coundown_timer.dart';
export 'package:hslms/common/components/default_text_field.dart';
export 'package:hslms/common/components/default_button.dart';
export 'package:hslms/common/components/main_tab_bar.dart';
export 'package:hslms/common/components/my_completed_module_progress.dart';
export 'package:hslms/common/components/my_current_module_progress.dart';
export 'package:hslms/common/components/notification_bar.dart';
export 'package:hslms/common/components/progress_bar.dart';
export 'package:hslms/common/components/progress_bar_flash.dart';
export 'package:hslms/common/components/progress_circular_percent_indicator.dart';
export 'package:hslms/common/components/reward_center.dart';
export 'package:hslms/common/components/rounded_flash.dart';
export 'package:hslms/common/components/social_post_body.dart';
export 'package:hslms/common/components/social_post_add_comment.dart';
export 'package:hslms/common/components/social_post_like.dart';
export 'package:hslms/common/components/social_post_no_comment.dart';
export 'package:hslms/common/components/social_post_user_comments.dart';
export 'package:hslms/common/components/title_name.dart';
export 'package:hslms/common/components/tool_bar.dart';
export 'package:hslms/common/components/timer.dart';
export 'package:hslms/common/components/user_avatar_level.dart';
export 'package:hslms/common/components/user_level.dart';
export 'package:hslms/common/components/user_full_name.dart';
export 'package:hslms/common/components/user_progress_bar.dart';
export 'package:hslms/common/components/round_button.dart';

// --config sub folder--
export 'package:hslms/common/config/app_providers.dart';
export 'package:hslms/common/config/app_router.dart';
export 'package:hslms/common/config/environment.dart';

// --styles sub folder--
export 'package:hslms/common/styles/app_colors.dart';
export 'package:hslms/common/styles/app_text.dart';

// -------------------data main folder--------------------
// --models sub folder--
export 'package:hslms/data/models/badge_model.dart';
export 'package:hslms/data/models/company_model.dart';
export 'package:hslms/data/models/completion_model.dart';
export 'package:hslms/data/models/course_model.dart'
    hide
        Detail,
        Rulevalue; // since both course model & completion model contain
export 'package:hslms/data/models/enrol_model.dart'
    hide Overviewfile; // since both course model & enrol model contain
export 'package:hslms/data/models/error_model.dart';
export 'package:hslms/data/models/getstream_model.dart'
    hide Activity; // since both getstream model & gradebook model contain
export 'package:hslms/data/models/gradebook_model.dart'
    hide Overviewfile; // since both course model & enrol model contain
export 'package:hslms/data/models/leaderboard_model.dart';
export 'package:hslms/data/models/learning_path_model.dart';
export 'package:hslms/data/models/notification_model.dart';
export 'package:hslms/data/models/quiz_model.dart';
export 'package:hslms/data/models/site_info_model.dart';
export 'package:hslms/data/models/socialwall_model.dart';
export 'package:hslms/data/models/token_model.dart';
export 'package:hslms/data/models/user_model.dart';
export 'package:hslms/data/models/user_progress_model.dart';
// --provider sub folder--
export 'package:hslms/data/providers/auth_provider.dart';
export 'package:hslms/data/providers/badge_provider.dart';
export 'package:hslms/data/providers/company_provider.dart';
export 'package:hslms/data/providers/completion_provider.dart';
export 'package:hslms/data/providers/course_provider.dart';
export 'package:hslms/data/providers/enrol_provider.dart';
export 'package:hslms/data/providers/getstream_provider.dart';
export 'package:hslms/data/providers/gradebook_provider.dart';
export 'package:hslms/data/providers/leaderboard_provider.dart';
export 'package:hslms/data/providers/learning_path_provider.dart';
export 'package:hslms/data/providers/notification_provider.dart';
export 'package:hslms/data/providers/quiz_main_provider.dart';
export 'package:hslms/data/providers/quiz_sub_provider.dart';
export 'package:hslms/data/providers/session_provider.dart';
export 'package:hslms/data/providers/socialwall_provider.dart';
export 'package:hslms/data/providers/user_progress_provider.dart';
export 'package:hslms/data/providers/user_provider.dart';

// --sample data sub folder
export 'package:hslms/data/sample_data/badge_sample_data.dart';
export 'package:hslms/data/sample_data/course_module_sample_data.dart';
export 'package:hslms/data/sample_data/course_overview_sample_data.dart';
export 'package:hslms/data/sample_data/course_review_sample_data.dart';
export 'package:hslms/data/sample_data/gradebook_courses_sample_data.dart';
export 'package:hslms/data/sample_data/quiz_attempts_sample_data.dart';
export 'package:hslms/data/sample_data/rating_chart_sample_data.dart';
export 'package:hslms/data/sample_data/top_employees_sample_data_widget.dart';
export 'package:hslms/data/sample_data/users_sample_data.dart';
// models section
export 'package:hslms/data/sample_data/models/badge_data.dart';
export 'package:hslms/data/sample_data/models/my_course_data.dart';
export 'package:hslms/data/sample_data/models/my_current_module_data.dart';
export 'package:hslms/data/sample_data/models/notification_data.dart';
export 'package:hslms/data/sample_data/models/social_post.dart';
export 'package:hslms/data/sample_data/models/upcoming_deadlines_model.dart';
//all_course_data sub section
export 'package:hslms/data/sample_data/models/all_course_data/category.dart';
export 'package:hslms/data/sample_data/models/all_course_data/all_course_data.dart';
//content_view sub section
// export 'package:hslms/data/sample_data/models/content_view/content.dart';
// export 'package:hslms/data/sample_data/models/content_view/module.dart';
//my_progress_bar_data sub section
export 'package:hslms/data/sample_data/models/my_progress_bar_data/my_individual_progress_bar_data.dart';
export 'package:hslms/data/sample_data/models/my_progress_bar_data/my_progress_bar_data.dart';

// providers section
export 'package:hslms/data/sample_data/providers/category_provider.dart';
export 'package:hslms/data/sample_data/providers/contetn_list_provider.dart';
export 'package:hslms/data/sample_data/providers/course_sample_provider.dart';
export 'package:hslms/data/sample_data/providers/earned_badge_provider.dart';
export 'package:hslms/data/sample_data/providers/my_course_provider.dart';
export 'package:hslms/data/sample_data/providers/my_current_module_provider.dart';
export 'package:hslms/data/sample_data/providers/my_progress_bar_provider.dart';
// export 'package:hslms/data/sample_data/providers/notification_provider.dart';
export 'package:hslms/data/sample_data/providers/social_post_provider.dart';
export 'package:hslms/data/sample_data/providers/upcoming_deadline_provider.dart';
export 'package:hslms/data/sample_data/providers/video_player_provider.dart';

// --services sub folder--
export 'package:hslms/data/services/auth_api_service.dart';
export 'package:hslms/data/services/badge_service.dart';
export 'package:hslms/data/services/company_service.dart';
export 'package:hslms/data/services/completion_service.dart';
export 'package:hslms/data/services/course_service.dart';
export 'package:hslms/data/services/enrol_service.dart';
export 'package:hslms/data/services/getstream_service.dart';
export 'package:hslms/data/services/gradebook_service.dart';
export 'package:hslms/data/services/leaderboard_service.dart';
export 'package:hslms/data/services/learning_path_service.dart';
export 'package:hslms/data/services/notification_service.dart';
export 'package:hslms/data/services/quiz_service.dart';
export 'package:hslms/data/services/site_info_service.dart';
export 'package:hslms/data/services/socialwall_service.dart';
export 'package:hslms/data/services/user_progress_service.dart';
export 'package:hslms/data/services/user_service.dart';
// implementation section
export 'package:hslms/data/services/implementation/auth_api_service_impl.dart';
export 'package:hslms/data/services/implementation/badge_service_impl.dart';
export 'package:hslms/data/services/implementation/company_service_impl.dart';
export 'package:hslms/data/services/implementation/completion_service_impl.dart';
export 'package:hslms/data/services/implementation/course_service_impl.dart';
export 'package:hslms/data/services/implementation/enrol_service_impl.dart';
export 'package:hslms/data/services/implementation/getstream_service_impl.dart';
export 'package:hslms/data/services/implementation/gradebook_service_impl.dart';
export 'package:hslms/data/services/implementation/leaderboard_service_impl.dart';
export 'package:hslms/data/services/implementation/learning_path_service_impl.dart';
export 'package:hslms/data/services/implementation/notification_service_impl.dart';
export 'package:hslms/data/services/implementation/pdf_service_impl.dart';
export 'package:hslms/data/services/implementation/quiz_service_impl.dart';
export 'package:hslms/data/services/implementation/site_info_service_impl.dart';
export 'package:hslms/data/services/implementation/socialwall_service_impl.dart';
export 'package:hslms/data/services/implementation/user_progress_service_impl.dart';
export 'package:hslms/data/services/implementation/user_service_impl.dart';
// -------------------utils main folder--------------------
// --constants sub folder--
export 'package:hslms/utils/constants/app_api.dart';
export 'package:hslms/utils/constants/app_fonts.dart';
export 'package:hslms/utils/constants/app_images.dart';
export 'package:hslms/utils/constants/app_routes.dart';
export 'package:hslms/utils/constants/app_string.dart';

// --formatters sub folder--
export 'package:hslms/utils/formatters/app_number_formats.dart';
export 'package:hslms/utils/formatters/app_date_time_formats.dart';

// --helper sub folder--
export 'package:hslms/utils/helper/app_custom_responsive.dart';
export 'package:hslms/utils/helper/app_futurebuilder.dart';
export 'package:hslms/utils/helper/app_responsive.dart';
export 'package:hslms/utils/helper/app_image_url_modifier.dart';
export 'package:hslms/utils/helper/error_code_manager.dart';

// -------------------views main folder--------------------
// --pages sub folder--
export 'package:hslms/session_wrapper.dart';
export 'package:hslms/views/pages/main_page.dart';

// course section
export 'package:hslms/views/pages/course/course_page_responsive.dart';
// all_course sub section
export 'package:hslms/views/pages/course/all_course/all_courses_page.dart';
export 'package:hslms/views/pages/course/all_course/course_card_page.dart';
export 'package:hslms/views/pages/course/all_course/category_widget.dart.dart';
// content view section sub section
export 'package:hslms/views/pages/course/content_view/activity_pdf.dart';
export 'package:hslms/views/pages/course/content_view/content_list_with_tiles_page.dart';
export 'package:hslms/views/pages/course/content_view/contetn_list_page.dart';
export 'package:hslms/views/pages/course/content_view/content_view_page.dart';
export 'package:hslms/views/pages/course/content_view/content_view_section_page.dart';
export 'package:hslms/views/pages/course/content_view/go_to_previous_module_page.dart';
export 'package:hslms/views/pages/course/content_view/go_to_next_module_page.dart';
// quiz part
export 'package:hslms/views/pages/course/content_view/quiz/activity_quiz_main_page.dart';
export 'package:hslms/views/pages/course/content_view/quiz/attempt_summary.dart';
export 'package:hslms/views/pages/course/content_view/quiz/previous_attempt_summary.dart';
export 'package:hslms/views/pages/course/content_view/quiz/q_type_essay.dart';
export 'package:hslms/views/pages/course/content_view/quiz/q_type_multichoice_checkbox.dart';
export 'package:hslms/views/pages/course/content_view/quiz/q_type_multichoice_radio.dart';
export 'package:hslms/views/pages/course/content_view/quiz/q_type_truefalse.dart';
export 'package:hslms/views/pages/course/content_view/quiz/quiz_attempt_button.dart';
export 'package:hslms/views/pages/course/content_view/quiz/quiz_attempt_page.dart';
export 'package:hslms/views/pages/course/content_view/quiz/quiz_attempt_summary_page.dart';
export 'package:hslms/views/pages/course/content_view/quiz/quiz_review_page.dart';
export 'package:hslms/views/pages/course/content_view/quiz/quiz_timer.dart';
// single course sub section
export 'package:hslms/views/pages/course/single_course/certification.dart';
export 'package:hslms/views/pages/course/single_course/courses_page.dart';
export 'package:hslms/views/pages/course/single_course/course_details_page.dart';
export 'package:hslms/views/pages/course/single_course/course_module.dart';
export 'package:hslms/views/pages/course/single_course/course_overview.dart';
export 'package:hslms/views/pages/course/single_course/course_review.dart';

// event section
export 'package:hslms/views/pages/event/events_page.dart';

// gradebook section
export 'package:hslms/views/pages/gradebook/gradebook_page.dart';
export 'package:hslms/views/pages/gradebook/gradebook_page_responsive.dart';

// home section
export 'package:hslms/views/pages/home/home_page.dart';
export 'package:hslms/views/pages/home/home_responsive.dart';
export 'package:hslms/views/pages/home/my_current_module_page.dart';
export 'package:hslms/views/pages/home/my_progress_bar_page.dart';
export 'package:hslms/views/pages/home/notification_page.dart';
export 'package:hslms/views/pages/home/profile_card.dart';
export 'package:hslms/views/pages/home/upcoming_deadlines_page.dart';
export 'package:hslms/views/pages/home/upcoming_deadline_tile.dart';
// my cousrse sub section
export 'package:hslms/views/pages/home/my_courses/most_popular_courses_page.dart';
export 'package:hslms/views/pages/home/my_courses/my_courses_page.dart';
export 'package:hslms/views/pages/home/my_courses/my_current_coures_page.dart';
export 'package:hslms/views/pages/home/my_courses/my_learning_path_page.dart';
export 'package:hslms/views/pages/home/my_courses/my_recent_courses_page.dart';
export 'package:hslms/views/pages/home/my_courses/my_recommended_course_page.dart';
//earned_badges sub section
export 'package:hslms/views/pages/home/earned_badges/earned_badges_page.dart';
export 'package:hslms/views/pages/home/earned_badges/horizontal_scroll_badges_page.dart';
//notification sub section
export 'package:hslms/views/pages/home/notification/notification_list.dart';
// socialwall sub section
export 'package:hslms/views/pages/home/socialwall/like_comment_home_page.dart';
export 'package:hslms/views/pages/home/socialwall/social_post_home_list.dart';
export 'package:hslms/views/pages/home/socialwall/social_post_home_tile.dart';

// leaderboard section
export 'package:hslms/views/pages/leaderboard/leaderboard_page.dart';
export 'package:hslms/views/pages/leaderboard/leaderboard_responsive.dart';
// achievement sub section
export 'package:hslms/views/pages/leaderboard/achievement/achievement_page.dart';
// measure up sub section
export 'package:hslms/views/pages/leaderboard/measure_up/measure_up_main_page.dart';
export 'package:hslms/views/pages/leaderboard/measure_up/measure_up_comparison_page.dart';
// top employee sub section
export 'package:hslms/views/pages/leaderboard/top_employee/global_rating_page.dart';
export 'package:hslms/views/pages/leaderboard/top_employee/top_employee_page.dart';

// login section
export 'package:hslms/views/pages/login/login_page.dart';
export 'package:hslms/views/pages/login/login_form.dart';
export 'package:hslms/views/pages/login/user_profile.dart';

// pathway section
export 'package:hslms/views/pages/pathway/pathways_page.dart'
    hide completedMilestonesCount;
export 'package:hslms/views/pages/pathway/pathways_responsive.dart';
export 'package:hslms/views/pages/pathway/milestone_page.dart';

// socialwall section
export 'package:hslms/views/pages/socialwall/like_comment_page.dart';
export 'package:hslms/views/pages/socialwall/social_post_list.dart';
export 'package:hslms/views/pages/socialwall/social_post_tile.dart';
export 'package:hslms/views/pages/socialwall/social_wall_page.dart';
export 'package:hslms/views/pages/socialwall/socialwall_responsive.dart';

// --components sub folder--
// course section
// module sub section
export 'package:hslms/views/components/course/module/module_container.dart';
export 'package:hslms/views/components/course/module/module_default_button.dart';
export 'package:hslms/views/components/course/module/module_progress_icon.dart';
// overview sub section
export 'package:hslms/views/components/course/overview/learning_card.dart';
export 'package:hslms/views/components/course/overview/about_the_course.dart';
export 'package:hslms/views/components/course/overview/how_learning_happens.dart';
// review sub section
export 'package:hslms/views/components/course/review/review_card.dart';
export 'package:hslms/views/components/course/review/reviews.dart';
export 'package:hslms/views/components/course/review/rating_chart.dart';
// content view sub section
export 'package:hslms/views/components/course/content_view/go_to_next_module.dart';
export 'package:hslms/views/components/course/content_view/go_to_previous_module.dart';
// activity types part
export 'package:hslms/views/components/course/content_view/activity_types/activity_video.dart';
export 'package:hslms/views/components/course/content_view/activity_types/pdf_header.dart';
// activity quiz sub-part
export 'package:hslms/views/components/course/content_view/activity_types/activity_quiz/attempt_summary_headers.dart';
export 'package:hslms/views/components/course/content_view/activity_types/activity_quiz/attempt_summary_info.dart';
export 'package:hslms/views/components/course/content_view/activity_types/activity_quiz/header_item.dart';
export 'package:hslms/views/components/course/content_view/activity_types/activity_quiz/previous_summary_headers.dart';
export 'package:hslms/views/components/course/content_view/activity_types/activity_quiz/question_header.dart';
export 'package:hslms/views/components/course/content_view/activity_types/activity_quiz/quiz_exit_button.dart';
export 'package:hslms/views/components/course/content_view/activity_types/activity_quiz/quiz_finish_button.dart';
export 'package:hslms/views/components/course/content_view/activity_types/activity_quiz/quiz_info.dart';
export 'package:hslms/views/components/course/content_view/activity_types/activity_quiz/quiz_info_item.dart';
export 'package:hslms/views/components/course/content_view/activity_types/activity_quiz/quiz_return_button.dart';
export 'package:hslms/views/components/course/content_view/activity_types/activity_quiz/quiz_submit_button.dart';
export 'package:hslms/views/components/course/content_view/activity_types/activity_quiz/review_feedback.dart';
export 'package:hslms/views/components/course/content_view/activity_types/activity_quiz/review_info.dart';
// content_view_section part
export 'package:hslms/views/components/course/content_view/content_view_section/chapter_header.dart';
export 'package:hslms/views/components/course/content_view/content_view_section/content_theory.dart';
export 'package:hslms/views/components/course/content_view/content_view_section/content_view_header.dart';
export 'package:hslms/views/components/course/content_view/content_view_section/intro_content_view_section_page.dart';
// module_with_content_list_section part
export 'package:hslms/views/components/course/content_view/module_with_content_list_section/content_list.dart';
export 'package:hslms/views/components/course/content_view/module_with_content_list_section/content_module_name.dart';
export 'package:hslms/views/components/course/content_view/module_with_content_list_section/content_module_progress.dart';
export 'package:hslms/views/components/course/content_view/module_with_content_list_section/content_name.dart';
export 'package:hslms/views/components/course/content_view/module_with_content_list_section/content_time_line_tile.dart';
// all_course sub section
export 'package:hslms/views/components/course/all_course/all_course_banner.dart';
export 'package:hslms/views/components/course/all_course/all_course_card.dart';
export 'package:hslms/views/components/course/all_course/category_tile_widget.dart';
export 'package:hslms/views/components/course/all_course/course_search_bar.dart';

// home section
export 'package:hslms/views/components/home/greeting_with_name.dart';
// profile card sub section
export 'package:hslms/views/components/home/profile_card/user_rank.dart';
// earned badges sub section
export 'package:hslms/views/components/home/earned_badges/badge_header.dart';
export 'package:hslms/views/components/home/earned_badges/earned_badge_widget.dart';
// upcomming deadlines sub section

export 'package:hslms/views/components/home/upcoming_deadlines/upcoming_deadlines_list.dart';
export 'package:hslms/views/components/home/upcoming_deadlines/upcoming_deadline.dart';
// my_courses sub section

export 'package:hslms/views/components/home/my_courses/course_banner.dart';
export 'package:hslms/views/components/home/my_courses/course_deadline_and_percentage.dart';
export 'package:hslms/views/components/home/my_courses/course_title_and_category.dart';
export 'package:hslms/views/components/home/my_courses/course_widget.dart';
export 'package:hslms/views/components/home/my_courses/my_course_list.dart';

// my_current_module sub section
export 'package:hslms/views/components/home/my_current_module/my_current_module_title.dart';
export 'package:hslms/views/components/home/my_current_module/my_current_module_widget.dart';
//  my_progress_bar_chart sub section
export 'package:hslms/views/components/home/my_progress_bar_chart/my_progress_bar_chart.dart';
export 'package:hslms/views/components/home/my_progress_bar_chart/my_progress_bar_header.dart';
export 'package:hslms/views/components/home/my_progress_bar_chart/my_progress_bar_graph.dart';

//  notification sub section
export 'package:hslms/views/components/home/notification/notification_tile.dart';

// leaderboard section
export 'package:hslms/views/components/leaderboard/achievement_type_points.dart';
export 'package:hslms/views/components/leaderboard/measure_up_opponent.dart';
export 'package:hslms/views/components/leaderboard/measure_up_user.dart';
export 'package:hslms/views/components/leaderboard/rounded_xp_container.dart';
export 'package:hslms/views/components/leaderboard/rounded_user_container.dart';
export 'package:hslms/views/components/leaderboard/top_employee_position_circle.dart';
export 'package:hslms/views/components/leaderboard/top_runner_ups.dart';
export 'package:hslms/views/components/leaderboard/top_winner.dart';
export 'package:hslms/views/components/leaderboard/user_achievement_comparison.dart';
export 'package:hslms/views/components/leaderboard/vs.dart';
export 'package:hslms/views/components/leaderboard/winner_circle.dart';

// gradebook section
export 'package:hslms/views/components/gradebook/course_card.dart';
export 'package:hslms/views/components/gradebook/exam_details_screen.dart';
export 'package:hslms/views/components/gradebook/get_certificate_screen.dart';
export 'package:hslms/views/components/gradebook/report_screen.dart';

// learning_path OR pathway section
export 'package:hslms/views/components/learning_path/learning_path_widget.dart';

// socialwall section
export 'package:hslms/views/components/socialwall/social_image.dart';
export 'package:hslms/views/components/socialwall/social_link.dart';
export 'package:hslms/views/components/socialwall/social_video.dart';
