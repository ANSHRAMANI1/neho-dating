import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/cosmic_compatibility_manual_section/cosmic_compatibility_manual_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'comparing_history_controller.dart';

class ComparingHistoryScreen extends GetView<ComparingHistoryController> {
  const ComparingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ComparingHistoryController>(
      init: ComparingHistoryController(authenticationAPIRepository: Get.find()),
      builder: (ComparingHistoryController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            FocusScopeNode currentFocus = FocusScope.of(context);
            if (!currentFocus.hasPrimaryFocus &&
                currentFocus.focusedChild != null) {
              FocusManager.instance.primaryFocus?.unfocus();
            }
          },
          child: PopScope(canPop: false,
            child: Scaffold(
              backgroundColor: customColors.brandColor,
              body: CustomInkWell(
                onTap: MediaQuery.of(context).viewInsets.bottom > 0
                    ? () {
                        FocusScope.of(context).unfocus();
                      }
                    : null,
                child: Container(
                  height: double.infinity,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        Theme.of(context).brightness ==
                                Brightness.light
                            ? ImageConstants.noiseBgLight
                            : ImageConstants.noiseBgDark,
                      ),
                    ),
                  ),
                  child: Column(
                    children: [
                      Column(
                        children: [
                          SizedBox(height: MediaQuery.of(context).padding.top),
                          SizedBox(height: 32),
                        ],
                      ),
                      Expanded(
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: Column(
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16.0,
                                    vertical: 8.0,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomBaseTextWidget(
                                        title:
                                            AppConstants.comparingHistoryTitle.tr,
                                        fontSize: 32,
                                        fontFamily: FontConstant.archivoBold,
                                        titleColor:
                                            customColors.onBoardTitleColor,
                                        height: 1.25,
                                      ),
                                      CustomBaseTextWidget(
                                        title:
                                            AppConstants.comparingHistoryDes.tr,
                                        fontSize: 18,
                                        fontFamily: FontConstant.archivoRegular,
                                        titleColor: customColors.onBoardDescColor,
                                        height: 1.25,
                                      ),
                                    ],
                                  ),
                                ),
                              ),SizedBox(height: 16,),
                             SizedBox(height: 450,child: SingleChildScrollView(
                               child: Column(children: List.generate(controller.getCompareMatchListResponseModel?.data?.length??0, (index) {

                                 final matchData = controller.getCompareMatchListResponseModel?.data?[index];
                                 final matchedUser = matchData?.matchedUser;
                                 final profileUrl = matchedUser?.profileUrl;
                                 return GestureDetector(onTap: () {
                                   Get.delete<CosmicCompatibilityManualController>(force: true);
                                   Get.toNamed(RoutesConstants.cosmicCompatibilityManualScreen,arguments: matchData);
                                 },
                                   child: Container(
                                     padding: EdgeInsets.all(16),
                                     decoration: BoxDecoration(
                                       border: Border.all(
                                         color:
                                         customColors
                                             .customTextFieldBorderColor ??
                                             Colors.grey,
                                       ),
                                       borderRadius: BorderRadius.circular(16),
                                     ),
                                     child: Row(
                                       children: [
                                         Container(
                                       height: 44,
                                       width: 44,
                                       decoration: BoxDecoration(
                                         color: Colors.black,
                                         borderRadius: BorderRadius.circular(8),
                                       ),
                                       child: ClipRRect(
                                         borderRadius: BorderRadius.circular(8),
                                         child: (profileUrl == null || profileUrl.isEmpty)
                                             ? SvgPicture.asset(
                                           ImageConstants.profileIcon,
                                           fit: BoxFit.cover,
                                         )
                                             : Image.network(
                                           profileUrl,
                                           fit: BoxFit.cover,
                                           errorBuilder: (context, error, stackTrace) => SvgPicture.asset(
                                             ImageConstants.profileIcon,
                                             fit: BoxFit.cover,
                                           ),
                                         ),
                                       ),
                                     ),
                                         SizedBox(width: 12),
                                         Expanded(
                                           child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                             mainAxisAlignment:
                                             MainAxisAlignment.spaceBetween,
                                             children: [
                                               CustomBaseTextWidget(
                                                 title: matchedUser?.name,
                                                 fontSize: 16,
                                                 fontFamily: FontConstant.archivoMedium,
                                                 titleColor:
                                                 customColors.onBoardTitleColor,

                                               ),SizedBox(height: 10,),
                                               CustomBaseTextWidget(
                                                 title: matchedUser?.gender,
                                                 fontSize: 12,
                                                 fontFamily:
                                                 FontConstant.archivoRegular,
                                                 titleColor:
                                                 customColors.onBoardDescColor,

                                               ),
                                             ],
                                           ),
                                         ),
                                         SvgPicture.asset(
                                           ImageConstants.viewCompareHistoryIcon,
                                           colorFilter: ColorFilter.mode(
                                             customColors.onBoardTitleColor!,
                                             BlendMode.srcIn,
                                           ),
                                         ).paddingSymmetric(horizontal: 15),
                                       ],
                                     ),
                                   ).paddingSymmetric(horizontal: 16).paddingOnly(bottom: 16),
                                 );
                               }),),
                             ),)
                            ],
                          ),
                        ),
                      ),
                      NehoCustomButton(
                        buttonText: AppConstants.checkCompatibility.tr,
                        secondary: true,
                        onCustomButtonTap: () {
                          Get.toNamed(RoutesConstants.checkCompatibilityPartnerScreen);
                          // Get.toNamed(
                          //   RoutesConstants.enterManualPartnerScreen,
                          // );
                        },
                      ).paddingSymmetric(horizontal: 16),

                      NehoCustomButton(
                        buttonText: AppConstants.findMatch.tr,
                        isPrimary: true,
                        onCustomButtonTap: () {
                          Get.toNamed(
                            controller.storedUserDataModel.profileCompleted==false?RoutesConstants.profileSetupMainScreen:RoutesConstants.homeNavigationScreen,
                          );
                        },
                      ).paddingSymmetric(horizontal: 16, vertical: 16),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
