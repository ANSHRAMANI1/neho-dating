// import 'package:flutter/material.dart';
//
// import 'package:get/get.dart';
//
// import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
// import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
// import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/profile_inner_common_widgets.dart';
// import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
//
// import '../../../Infrastructure/Commons/Constants/app_constants.dart';
// import '../../common_widgets/neho_custom_button.dart';
// import 'profile_inner_flow_screens__controller.dart';
//
// class SelectableInnerFlowScreen extends GetView<ProfileInnerFLowScreensController> {
//   const SelectableInnerFlowScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<ProfileInnerFLowScreensController>(
//       init: ProfileInnerFLowScreensController(),
//       builder: (ProfileInnerFLowScreensController controller) {
//         final customColors = Theme.of(context).extension<MyCustomColors>()!;
//         final SettingItemModel item = controller.settingList.firstWhere((e) => e.titleKey == controller.screenContent);
//         return Material(
//           color: customColors.brandColor,
//
//           child: Container(
//             height: MediaQuery.of(context).size.height,
//             width: MediaQuery.of(context).size.width,
//             decoration: BoxDecoration(color: customColors.brandColor),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(height: MediaQuery.of(context).padding.top),
//                 Container(
//                   alignment: Alignment.centerLeft,
//                   width: MediaQuery.of(context).size.width,
//                   height: 72,
//                   child: NehoCustomGlassEffectButton(
//                     onTap: () {
//                       Get.back();
//                     },
//                     imagePath: ImageConstants.backIcon,
//                   ),
//                 ),
//
//                 Expanded(
//                   child: Expanded(
//                     child: NehoSelectableOptionsSection(
//                       title: AppConstants.gender.tr,
//                       description: AppConstants.genderDescription.tr,
//                       options: controller.genderOptions,
//                       selectedList: controller.genderSelected,
//                       multiSelect: false,
//                       onSelect: (value) {
//                         controller.updateGender(value); // <-- updates correctly
//                       },
//                     ),
//                   ),
//                 ),
//                 // Expanded(
//                 //   child: Expanded(
//                 //     child: NehoSelectableOptionsSection(
//                 //       title: item.titleKey.tr,
//                 //       description: item.descriptionKey.tr,
//                 //       options: item.optionKeys.map((e) => e.tr).toList(),
//                 //       selectedList: item.selectedKeys,
//                 //       multiSelect: item.multiSelect,
//                 //       onSelect: (value) => controller.toggleOption(item, value),
//                 //     ),
//                 //   ),
//                 // ),
//                 SafeArea(child: NehoCustomButton(buttonText: AppConstants.saveChanges.tr, isPrimary: true).paddingSymmetric(vertical: 16)),
//               ],
//             ).paddingSymmetric(horizontal: 16),
//           ),
//         );
//       },
//     );
//   }
// }
