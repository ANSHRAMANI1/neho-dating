import 'package:get/get.dart';
import 'package:neho_app/UI/screens/apply_filter_section/apply_filter_binding.dart';
import 'package:neho_app/UI/screens/apply_filter_section/apply_filter_screen.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_drinking_section/filter_drinking_binding.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_drinking_section/filter_drinking_screen.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_hoping_find_section/filter_hoping_find_binding.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_hoping_find_section/filter_hoping_find_screen.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_interests_section/filter_interests_binding.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_interests_section/filter_interests_screen.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_preferred_meeting_gender_section/filter_preferred_meeting_gender_binding.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_preferred_meeting_gender_section/filter_preferred_meeting_gender_screen.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_religion_section/filter_religion_binding.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_religion_section/filter_religion_screen.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_smoking_section/filter_smoking_binding.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_smoking_section/filter_smoking_screen.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_star_sign_section/filter_star_sign_binding.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_star_sign_section/filter_star_sign_screen.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_workout_section/filter_workout_binding.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_workout_section/filter_workout_screen.dart';
import 'package:neho_app/UI/screens/check_compatibility_partner_section/check_compatibility_partner_binding.dart';
import 'package:neho_app/UI/screens/check_compatibility_partner_section/check_compatibility_partner_screen.dart';
import 'package:neho_app/UI/screens/comparing_history/comparing_history_binding.dart';
import 'package:neho_app/UI/screens/comparing_history/comparing_history_screen.dart';
import 'package:neho_app/UI/screens/complement_boost/complement_boost_binding.dart';
import 'package:neho_app/UI/screens/complement_boost/complement_boost_screen.dart';
import 'package:neho_app/UI/screens/compliment_section/compliment_binding.dart';
import 'package:neho_app/UI/screens/compliment_section/compliment_screen.dart';
import 'package:neho_app/UI/screens/cosmic_boost/cosmic_boost_binding.dart';
import 'package:neho_app/UI/screens/cosmic_boost/cosmic_boost_screen.dart';
import 'package:neho_app/UI/screens/cosmic_compatibility_manual_section/cosmic_compatibility_manual_binding.dart';
import 'package:neho_app/UI/screens/cosmic_compatibility_manual_section/cosmic_compatibility_manual_screen.dart';
import 'package:neho_app/UI/screens/enter_partner_manual_section/enter_manual_partner_binding.dart';
import 'package:neho_app/UI/screens/enter_partner_manual_section/enter_manual_partner_screen.dart';
import 'package:neho_app/UI/screens/home_navigation_section/home_navigation_binding.dart';
import 'package:neho_app/UI/screens/home_navigation_section/home_navigation_screen.dart';
import 'package:neho_app/UI/screens/match_user_section/match_user_binding.dart';
import 'package:neho_app/UI/screens/match_user_section/matched_user_screen.dart';
import 'package:neho_app/UI/screens/notification_section/notification_binding.dart';
import 'package:neho_app/UI/screens/notification_section/notification_screen.dart';
import 'package:neho_app/UI/screens/on_board/onboard_screen.dart';
import 'package:neho_app/UI/screens/on_board/onboard_screen_binding.dart';
import 'package:neho_app/UI/screens/onboarding_section/change_password_section/change_password_binding.dart';
import 'package:neho_app/UI/screens/onboarding_section/change_password_section/change_password_screen.dart';
import 'package:neho_app/UI/screens/onboarding_section/create_account_section/create_account_binding.dart';
import 'package:neho_app/UI/screens/onboarding_section/create_account_section/create_account_screen.dart';
import 'package:neho_app/UI/screens/onboarding_section/forget_password_section/forgot_password_binding.dart';
import 'package:neho_app/UI/screens/onboarding_section/forget_password_section/forgot_password_screen.dart';
import 'package:neho_app/UI/screens/onboarding_section/login_section/login_binding.dart';
import 'package:neho_app/UI/screens/onboarding_section/login_section/login_screen.dart';
import 'package:neho_app/UI/screens/onboarding_section/reset_password_success_section/reset_password_success_binding.dart';
import 'package:neho_app/UI/screens/onboarding_section/reset_password_success_section/reset_password_success_screen.dart';
import 'package:neho_app/UI/screens/onboarding_section/splash_section/splash_binding.dart';
import 'package:neho_app/UI/screens/onboarding_section/splash_section/splash_screen.dart';
import 'package:neho_app/UI/screens/onboarding_section/verify_code_section/verify_code_binding.dart';
import 'package:neho_app/UI/screens/onboarding_section/verify_code_section/verify_code_screen.dart';
import 'package:neho_app/UI/screens/onboarding_section/verify_reset_password_section/verify_reset_password_binding.dart';
import 'package:neho_app/UI/screens/onboarding_section/verify_reset_password_section/verify_reset_password_screen.dart';
import 'package:neho_app/UI/screens/other_user_profile/other_user_profile_binding.dart';
import 'package:neho_app/UI/screens/other_user_profile/other_user_profile_screen.dart';
import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/drinking_inner_flow_screen.dart';
import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/exercise_inner_flow_screen.dart';
import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/gender_inner_flow_screen.dart';
import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/have_kids_inner_flow_screen.dart';
import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/kids_inner_flow_screen.dart';
import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/looking_for_inner_flow_screen.dart';
import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/multi_selectable_screens/multi_selectable_inner_flow_screens__binding.dart';
import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/religion_inner_flow_screen.dart';
import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/smoking_inner_flow_screen.dart';
import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/star_sign_inner_flow_screen.dart';
import 'package:neho_app/UI/screens/profile_screen_dir/profile_verify_reject_section/profile_verify_reject_binding.dart';
import 'package:neho_app/UI/screens/profile_screen_dir/profile_verify_reject_section/profile_verify_reject_screen.dart';
import 'package:neho_app/UI/screens/profile_screen_dir/profile_verify_success_section/profile_verify_success_binding.dart';
import 'package:neho_app/UI/screens/profile_screen_dir/profile_verify_success_section/profile_verify_success_screen.dart';
import 'package:neho_app/UI/screens/profile_setup_section/account_create_success_section/account_create_success_binding.dart';
import 'package:neho_app/UI/screens/profile_setup_section/account_create_success_section/account_create_success_screen.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_main_binding.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_main_screen.dart';
import 'package:neho_app/UI/screens/qr_screen/qr_binding.dart';
import 'package:neho_app/UI/screens/qr_screen/qr_scanner_screen.dart';
import 'package:neho_app/UI/screens/qr_screen/qr_screen.dart';
import 'package:neho_app/UI/screens/redeem_points_section/redeem_points_binding.dart';
import 'package:neho_app/UI/screens/redeem_points_section/redeem_points_screen.dart';
import 'package:neho_app/UI/screens/subscription/subscription_binding.dart';
import 'package:neho_app/UI/screens/subscription/subscription_screen.dart';
import 'package:neho_app/UI/screens/voice_call_flow/audio_incoming_call_screen.dart';
import 'package:neho_app/UI/screens/voice_call_flow/video_incoming_call_screen.dart';
import 'package:neho_app/UI/screens/voice_call_flow/video_outgoing_call_screen.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';

import '../../../UI/screens/chat_flow_screens/chat_details_screen_dir/chat_details_screen.dart';
import '../../../UI/screens/chat_flow_screens/chat_details_screen_dir/chat_details_screen_binding.dart';
import '../../../UI/screens/chat_flow_screens/chat_home_screen.dart';
import '../../../UI/screens/chat_flow_screens/chat_home_screen_binding.dart';
import '../../../UI/screens/chat_flow_screens/chat_profile_screen_dir/chat_profile_screen.dart';
import '../../../UI/screens/chat_flow_screens/chat_profile_screen_dir/chat_profile_screen_binding.dart';
import '../../../UI/screens/chat_flow_screens/chat_screen_dir/chat_screen.dart';
import '../../../UI/screens/chat_flow_screens/chat_screen_dir/chat_screen_binding.dart';
import '../../../UI/screens/edit_profile_screen_dir/edit_profile_screen.dart';
import '../../../UI/screens/edit_profile_screen_dir/edit_profile_screen_binding.dart';
import '../../../UI/screens/notification_setting_screen_dir/notification_setting_screen.dart';
import '../../../UI/screens/notification_setting_screen_dir/notification_setting_screen_binding.dart';
import '../../../UI/screens/profile_inner_flow_screens_dir/multi_selectable_screens/hobbies_inner_flow_screen.dart';
import '../../../UI/screens/profile_inner_flow_screens_dir/multi_selectable_screens/language_inner_flow_screen.dart';
import '../../../UI/screens/profile_inner_flow_screens_dir/multi_selectable_screens/qualities_inner_flow_screen.dart';
import '../../../UI/screens/profile_inner_flow_screens_dir/profile_strengh_dir/profile_strength_inner_flow_screen.dart';
import '../../../UI/screens/profile_inner_flow_screens_dir/profile_strengh_dir/profile_strength_inner_flow_screens__binding.dart';
import '../../../UI/screens/profile_inner_flow_screens_dir/writable_screens/bio_inner_flow_screen.dart';
import '../../../UI/screens/profile_inner_flow_screens_dir/writable_screens/education_inner_flow_screen.dart';
import '../../../UI/screens/profile_inner_flow_screens_dir/height_inner_flow_screen.dart';
import '../../../UI/screens/profile_inner_flow_screens_dir/writable_screens/location_inner_flow_screen.dart';
import '../../../UI/screens/profile_inner_flow_screens_dir/writable_screens/opening_move_inner_flow_screen.dart';
import '../../../UI/screens/profile_inner_flow_screens_dir/writable_screens/writable_inner_flow_screens_binding.dart';
import '../../../UI/screens/profile_inner_flow_screens_dir/profile_inner_flow_screens__binding.dart';
import '../../../UI/screens/profile_inner_flow_screens_dir/writable_screens/work_inner_flow_screen.dart';
import '../../../UI/screens/profile_screen_dir/profile_screen.dart';
import '../../../UI/screens/profile_screen_dir/profile_screen_binding.dart';
import '../../../UI/screens/setting_profile_flow_screens_dir/change_password_screens_dir/change_password_setting_profile_screen.dart';
import '../../../UI/screens/setting_profile_flow_screens_dir/change_password_screens_dir/change_password_setting_profile_screen_binding.dart';
import '../../../UI/screens/setting_profile_flow_screens_dir/change_password_screens_dir/password_reset_success_section/password_reset_success_binding.dart';
import '../../../UI/screens/setting_profile_flow_screens_dir/change_password_screens_dir/password_reset_success_section/password_reset_success_screen.dart';
import '../../../UI/screens/setting_screen_dir/active_device_section_dir/active_devices_binding.dart';
import '../../../UI/screens/setting_screen_dir/active_device_section_dir/active_devices_screen.dart';
import '../../../UI/screens/setting_screen_dir/setting_screen.dart';
import '../../../UI/screens/setting_screen_dir/setting_screen_binding.dart';
import '../../../UI/screens/voice_call_flow/audio_outgoing_call_screen.dart';

class AppPages {
  static String initial = RoutesConstants.splashScreen;
  static final routes = [
    GetPage(
      name: RoutesConstants.audioIncomingCallScreen,
      page: () => const AudioIncomingCallScreen(),
      preventDuplicates: true,
    ),
    GetPage(
      name: RoutesConstants.videoIncomingCallScreen,
      page: () => const VideoIncomingCallScreen(),
      preventDuplicates: true,
    ),

    GetPage(
      name: RoutesConstants.audioOutgoingCallScreen,
      page: () => AudioOutgoingCallScreen(),
    ),
    GetPage(
      name: RoutesConstants.videoOutgoingCallScreen,
      page: () => VideoOutgoingCallScreen(),
    ),
    GetPage(
      name: RoutesConstants.splashScreen,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: RoutesConstants.loginScreen,
      page: () => const LoginScreen(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: RoutesConstants.onBoardScreen,
      page: () => const OnboardingScreen(),
      binding: OnboardScreenBinding(),
    ),
    GetPage(
      name: RoutesConstants.forgotPasswordScreen,
      page: () => const ForgetPasswordScreen(),
      binding: ForgotPasswordBinding(),
    ),
    GetPage(
      name: RoutesConstants.verifyResetPasswordScreen,
      page: () => const VerifyResetPasswordScreen(),
      binding: VerifyResetPasswordBinding(),
    ),
    GetPage(
      name: RoutesConstants.verifyCodeScreen,
      page: () => const VerifyCodeScreen(),
      binding: VerifyCodeBinding(),
    ),
    GetPage(
      name: RoutesConstants.changePasswordScreen,
      page: () => const ChangePasswordScreen(),
      binding: ChangePasswordBinding(),
    ),
    GetPage(
      name: RoutesConstants.resetPasswordSuccessScreen,
      page: () => const ResetPasswordSuccessScreen(),
      binding: ResetPasswordSuccessBinding(),
    ),
    GetPage(
      name: RoutesConstants.createAccountScreen,
      page: () => const CreateAccountScreen(),
      binding: CreateAccountBinding(),
    ),
    GetPage(
      name: RoutesConstants.profileSetupMainScreen,
      page: () => const ProfileSetupMainScreen(),
      binding: ProfileSetupMainBinding(),
    ),
    GetPage(
      name: RoutesConstants.accountCreateSuccessScreen,
      page: () => const AccountCreateSuccessScreen(),
      binding: AccountCreateSuccessBinding(),
    ),
    GetPage(
      name: RoutesConstants.passwordResetSuccessScreen,
      page: () => const PasswordResetSuccessScreen(),
      binding: PasswordResetSuccessBinding(),
    ),
    GetPage(
      name: RoutesConstants.homeNavigationScreen,
      page: () => const HomeNavigationScreen(),
      binding: HomeNavigationBinding(),
    ),

    // GetPage(
    //   name: RoutesConstants.selectableInnerFlowScreen,
    //   page: () => const SelectableInnerFlowScreen(),
    //   binding: ProfileInnerFLowScreensBinding(),
    // ),
    GetPage(
      name: RoutesConstants.genderInnerFlowScreen,
      page: () => const GenderInnerFlowScreen(),
      binding: ProfileInnerFLowScreensBinding(),
    ),
    GetPage(
      name: RoutesConstants.exerciseInnerFlowScreen,
      page: () => const ExerciseInnerFlowScreen(),
      binding: ProfileInnerFLowScreensBinding(),
    ),
    GetPage(
      name: RoutesConstants.drinkingInnerFlowScreen,
      page: () => const DrinkingInnerFlowScreen(),
      binding: ProfileInnerFLowScreensBinding(),
    ),
    GetPage(
      name: RoutesConstants.smokingInnerFlowScreen,
      page: () => const SmokingInnerFlowScreen(),
      binding: ProfileInnerFLowScreensBinding(),
    ),
    GetPage(
      name: RoutesConstants.lookingForInnerFlowScreen,
      page: () => const LookingForInnerFlowScreen(),
      binding: ProfileInnerFLowScreensBinding(),
    ),
    GetPage(
      name: RoutesConstants.kidsInnerFlowScreen,
      page: () => const KidsInnerFlowScreen(),
      binding: ProfileInnerFLowScreensBinding(),
    ),
    GetPage(
      name: RoutesConstants.haveKidsInnerFlowScreen,
      page: () => const HaveKidsInnerFlowScreen(),
      binding: ProfileInnerFLowScreensBinding(),
    ),
    GetPage(
      name: RoutesConstants.starSignInnerFlowScreen,
      page: () => const StarSignInnerFlowScreen(),
      binding: ProfileInnerFLowScreensBinding(),
    ),
    GetPage(
      name: RoutesConstants.religionInnerFlowScreen,
      page: () => const ReligionInnerFlowScreen(),
      binding: ProfileInnerFLowScreensBinding(),
    ),
    GetPage(
      name: RoutesConstants.profileStrengthInnerFlowScreen,
      page: () => const ProfileStrengthInnerFlowScreen(),
      binding: ProfileStrengthInnerFLowScreensBinding(),
    ),

    GetPage(
      name: RoutesConstants.heightInnerFlowScreen,
      page: () => const HeightInnerFlowScreen(),
      binding: ProfileInnerFLowScreensBinding(),
    ),
    GetPage(
      name: RoutesConstants.workInnerFlowScreen,
      page: () => const WorkInnerFlowScreen(),
      binding: WritableInnerFLowScreensBinding(),
    ),
    GetPage(
      name: RoutesConstants.educationInnerFlowScreen,
      page: () => const EducationInnerFlowScreen(),
      binding: WritableInnerFLowScreensBinding(),
    ),
    GetPage(
      name: RoutesConstants.locationInnerFlowScreen,
      page: () => const LocationInnerFlowScreen(),
      binding: WritableInnerFLowScreensBinding(),
    ),
    GetPage(
      name: RoutesConstants.bioInnerFlowScreen,
      page: () => const BioInnerFlowScreen(),
      binding: WritableInnerFLowScreensBinding(),
    ),GetPage(
      name: RoutesConstants.openingMoveInnerFlowScreen,
      page: () => const OpeningMoveInnerFlowScreen(),
      binding: WritableInnerFLowScreensBinding(),
    ),  GetPage(
      name: RoutesConstants.hobbiesInnerFlowScreen,
      page: () => const HobbiesInnerFlowScreen(),
      binding: MultiSelectableInnerFLowScreensBinding(),
    ),
    GetPage(
      name: RoutesConstants.qualitiesInnerFlowScreen,
      page: () => const QualitiesInnerFlowScreen(),
      binding: MultiSelectableInnerFLowScreensBinding(),
    ),
    GetPage(
      name: RoutesConstants.languageInnerFlowScreen,
      page: () => const LanguageInnerFlowScreen(),
      binding: MultiSelectableInnerFLowScreensBinding(),
    ),GetPage(
      name: RoutesConstants.changePasswordSettingProfileScreen,
      page: () => const ChangePasswordSettingProfileScreen(),
      binding: ChangePasswordSettingProfileScreenBinding(),
    ),

    GetPage(
      name: RoutesConstants.settingScreen,
      page: () => const SettingScreen(),
      binding: SettingScreenBinding(),
    ), GetPage(
      name: RoutesConstants.notificationSettingScreen,
      page: () => const NotificationSettingScreen(),
      binding: NotificationSettingScreenBinding(),
    ),GetPage(
      name: RoutesConstants.editProfileScreen,
      page: () => const EditProfileScreen(),
      binding: EditProfileScreenBinding(),
    ),
    GetPage(
      name: RoutesConstants.profileScreen,
      page: () => const ProfileScreen(),
      binding: ProfileScreenBinding(),
    ),
    GetPage(
      name: RoutesConstants.notificationScreen,
      page: () => const NotificationScreen(),
      binding: NotificationBinding(),
    ),
    GetPage(
      name: RoutesConstants.activeDevicesScreen,
      page: () => const ActiveDevicesScreen(),
      binding: ActiveDevicesBinding(),
    ),
    GetPage(
      name: RoutesConstants.chatHomeScreen,
      page: () => const ChatHomeScreen(),
      binding: ChatHomeScreenBinding(),
    ),
    GetPage(
      name: RoutesConstants.chatScreen,
      page: () => const ChatScreen(),
      binding: ChatScreenBinding(),
      transition: Transition.noTransition,
      transitionDuration: const Duration(milliseconds: 450),
    ), GetPage(
      name: RoutesConstants.chatDetailsScreen,
      page: () => const ChatDetailsScreen(),
      binding: ChatDetailsScreenBinding(),
    ),
    GetPage(
      name: RoutesConstants.checkCompatibilityPartnerScreen,
      page: () => const CheckCompatibilityPartnerScreen(),
      binding: CheckCompatibilityPartnerBinding(),
    ),
    GetPage(
      name: RoutesConstants.comparingHistoryScreen,
      page: () => const ComparingHistoryScreen(),
      binding: ComparingHistoryBinding(),
    ),
    GetPage(
      name: RoutesConstants.enterManualPartnerScreen,
      page: () => const EnterManualPartnerScreen(),
      binding: EnterManualPartnerBinding(),
    ),
    GetPage(
      name: RoutesConstants.cosmicCompatibilityManualScreen,
      page: () => const CosmicCompatibilityManualScreen(),
      binding: CosmicCompatibilityManualBinding(),
    ),
    GetPage(
      name: RoutesConstants.matchUserScreen,
      page: () => const MatchedUserScreen(),
      binding: MatchUserBinding(),
    ),
    GetPage(
      name: RoutesConstants.chatProfileScreen,
      page: () => const ChatProfileScreen(),
      binding: ChatProfileScreenBinding(),
    ),
    GetPage(
      name: RoutesConstants.applyFilterScreen,
      page: () => const ApplyFilterScreen(),
      binding: ApplyFilterBinding(),
    ),
    GetPage(
      name: RoutesConstants.filterPreferredMeetingGenderScreen,
      page: () => const FilterPreferredMeetingGenderScreen(),
      binding: FilterPreferredMeetingGenderBinding(),
    ),
    GetPage(
      name: RoutesConstants.filterHopingFindScreen,
      page: () => const FilterHopingFindScreen(),
      binding: FilterHopingFindBinding(),
    ),
    GetPage(
      name: RoutesConstants.filterInterestsScreen,
      page: () => const FilterInterestsScreen(),
      binding: FilterInterestsBinding(),
    ),
    GetPage(
      name: RoutesConstants.filterWorkoutScreen,
      page: () => const FilterWorkoutScreen(),
      binding: FilterWorkoutBinding(),
    ),
    GetPage(
      name: RoutesConstants.filterDrinkingScreen,
      page: () => const FilterDrinkingScreen(),
      binding: FilterDrinkingBinding(),
    ),
    GetPage(
      name: RoutesConstants.filterSmokingScreen,
      page: () => const FilterSmokingScreen(),
      binding: FilterSmokingBinding(),
    ),
    GetPage(
      name: RoutesConstants.filterStarSignScreen,
      page: () => const FilterStarSignScreen(),
      binding: FilterStarSignBinding(),
    ),
    GetPage(
      name: RoutesConstants.filterReligionScreen,
      page: () => const FilterReligionScreen(),
      binding: FilterReligionBinding(),
    ),
    GetPage(
      name: RoutesConstants.qrScreen,
      page: () => const QRScreen(),
      binding: QRBinding(),
    ),
    GetPage(
      name: RoutesConstants.qrScannerScreen,
      page: () => const QRScannerScreen(),
      binding: QRBinding(),
    ),
    GetPage(
      name: RoutesConstants.complimentScreen,
      page: () => const ComplimentScreen(),
      binding: ComplimentBinding(),
    ),
    GetPage(
      name: RoutesConstants.otherUserProfile,
      page: () => const OtherUserProfileScreen(),
      binding: OtherUserProfileBinding(),
    ),
    GetPage(
      name: RoutesConstants.subscriptionScreen,
      page: () => const SubscriptionScreen(),
      binding: SubscriptionScreenBinding(),
    ),
    GetPage(
      name: RoutesConstants.cosmicBoostScreen,
      page: () => const CosmicBoostScreen(),
      binding: CosmicBoostBinding(),
    ),
    GetPage(
      name: RoutesConstants.complimentBoostScreen,
      page: () => const ComplementBoostScreen(),
      binding: ComplementBinding(),
    ),
    GetPage(
      name: RoutesConstants.redeemPointsScreen,
      page: () => const RedeemPointsScreen(),
      binding: RedeemPointsBinding(),
    ),
    GetPage(
      name: RoutesConstants.profileVerifySuccessScreen,
      page: () => const ProfileVerifySuccessScreen(),
      binding: ProfileVerifySuccessBinding(),
    ),
    GetPage(
      name: RoutesConstants.profileVerifyRejectScreen,
      page: () => const ProfileVerifyRejectScreen(),
      binding: ProfileVerifyRejectBinding(),
    ),
  ];
}
