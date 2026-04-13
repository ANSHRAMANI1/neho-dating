import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/commons/ImageService/image_services.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/qr_screen/qr_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

import '../../../infrastructure/commons/constants/app_constants.dart';

class QRScreen extends GetView<QrController> {
  const QRScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<QrController>(
      init: QrController(),
      builder: (QrController controller) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    log("qr controller data ===> ${controller.storedUserDataModel.name}");
     return Scaffold(
       backgroundColor: customColors.brandColor,
       body: Container(
         height: double.infinity,
         width: double.infinity,
         decoration: BoxDecoration(
           image: DecorationImage(
             image: AssetImage(
               (Theme.of(context).brightness == Brightness.light
                   ? ImageConstants.noiseBgLight
                   : ImageConstants.noiseBgDark),
             ),
             fit: BoxFit.cover,
           ),
           color: customColors.brandColor,
         ),
         child: Column(
           children: [
             Container(height: MediaQuery.of(context).padding.top),
             SizedBox(
               width: MediaQuery.of(context).size.width,
               height: 72,
               child: Padding(
                 padding: const EdgeInsets.symmetric(horizontal: 16.0),
                 child: Row(
                   crossAxisAlignment: CrossAxisAlignment.center,
                   mainAxisAlignment: MainAxisAlignment.start,
                   children: [
                     NehoCustomGlassEffectButton(
                       onTap: () {
                         Get.back();
                       },
                     ),
                     SizedBox(width: 12),
                     Expanded(
                       child: CustomBaseTextWidget(
                         title: AppConstants.profileScanner.tr,
                         fontSize: 24,
                         titleColor: customColors.onBoardTitleColor,
                         fontFamily: FontConstant.archivoMedium,
                       ),
                     ),
                     SizedBox(width: 12),
                   ],
                 ),
               ),
             ),
             CustomBaseTextWidget(
               title: "${controller.storedUserDataModel.name}",
               fontSize: 20,
               titleColor: customColors.onBoardTitleColor,
               fontFamily: FontConstant.archivoSemiBold,
             ),
             SizedBox(height: 2,),
             CustomBaseTextWidget(
               title: "@${controller.storedUserDataModel.username}",
               fontSize: 14,
               titleColor: customColors.onBoardTitleColor,
               fontFamily: FontConstant.archivoRegular,
             ),
             Padding(
               padding: const EdgeInsets.symmetric(vertical: 16.0),
               child: CachedNetworkImage(
                 key: ValueKey(controller.storedUserDataModel.userQR ?? ""),
                 cacheManager: CachedNetworkImageProvider.defaultCacheManager,
                 useOldImageOnUrlChange: true,
                 width: 280,
                 height: 280,
                 imageUrl: controller.storedUserDataModel.userQR ?? "",
                 imageBuilder: (context, imageProvider) =>Container(
                   width: (MediaQuery.of(context).size.width - 48) * 0.4,
                   height: 172,
                   decoration: ShapeDecoration(
                     shape: RoundedRectangleBorder(
                       borderRadius: BorderRadiusGeometry.all(Radius.circular(12)),
                       side: BorderSide(color: Colors.white, width: 2),
                     ),
                     color: Color(0XFFFBE6FF),
                     image: DecorationImage(image: NetworkImage(controller.storedUserDataModel.userQR ?? "")),
                   ),
                 ),
                 placeholder: (context, url) => Container(
                   width: (MediaQuery.of(context).size.width - 48) * 0.5,
                   height: 212,
                   decoration: ShapeDecoration(
                     shape: RoundedRectangleBorder(
                       borderRadius: BorderRadiusGeometry.all(Radius.circular(12)),
                     ),
                     color: Color(0XFFFBE6FF),
                   ),
                   child: Center(child: CircularProgressIndicator()),
                 ),
                 errorWidget: (context, url, error) => Container(
                   width: (MediaQuery.of(context).size.width - 48) * 0.5,
                   height: 212,
                   decoration: ShapeDecoration(
                     shape: RoundedRectangleBorder(
                       borderRadius: BorderRadiusGeometry.all(Radius.circular(12)),
                     ),
                     color: Color(0XFFFBE6FF),
                   ),
                   child: Center(child: CircularProgressIndicator()),
                 ),
               ),
             ),
             CustomBaseTextWidget(
               title: AppConstants.foundAfter.tr,
               fontSize: 18,
               titleColor: customColors.onBoardTitleColor,
               fontFamily: FontConstant.archivoBold,
             ),
             SizedBox(height: 2,),
             SizedBox(
               width: 280,
               child: CustomBaseTextWidget(
                 title: AppConstants.foundAfterDesc.tr,
                 fontSize: 14,
                 titleColor: customColors.onBoardDescColor,
                 fontFamily: FontConstant.archivoRegular,
                 titleTextAlign: TextAlign.center,
               ),
             ),
             SizedBox(height: 32,),
             Row(
               mainAxisAlignment: MainAxisAlignment.center,
               children: [
                 Column(
                   children: [
                     NehoCustomGlassEffectButton(
                       onTap: () {
                         ImageDownloadService().downloadImage(controller.storedUserDataModel.userQR ?? "",context);
                       },
                       imagePath: ImageConstants.downloadIcon,
                     ),
                     CustomBaseTextWidget(
                       title: AppConstants.download.tr,
                       fontSize: 14,
                       titleColor: customColors.onBoardDescColor,
                       fontFamily: FontConstant.archivoMedium,
                     ),
                   ],
                 ),
                 Padding(
                   padding: const EdgeInsets.symmetric(horizontal: 32.0),
                   child: Column(
                     children: [
                       NehoCustomGlassEffectButton(
                         onTap: () {
                           ImageDownloadService().shareImage(controller.storedUserDataModel.userQR ?? "",context);
                         },
                         imagePath: ImageConstants.shareIcon,
                       ),
                       CustomBaseTextWidget(
                         title: AppConstants.share.tr,
                         fontSize: 14,
                         titleColor: customColors.onBoardDescColor,
                         fontFamily: FontConstant.archivoMedium,
                       ),
                     ],
                   ),
                 ),
                 Column(
                   children: [
                     NehoCustomGlassEffectButton(
                       onTap: () {
                          Get.toNamed(RoutesConstants.qrScannerScreen);
                       },
                       imagePath: ImageConstants.scanQrIcon,
                     ),
                     CustomBaseTextWidget(
                       title: AppConstants.scanQR.tr,
                       fontSize: 14,
                       titleColor: customColors.onBoardDescColor,
                       fontFamily: FontConstant.archivoMedium,
                     ),
                   ],
                 ),

               ],
             )
           ],
         ),
       ),
     );
      });
  }
}


