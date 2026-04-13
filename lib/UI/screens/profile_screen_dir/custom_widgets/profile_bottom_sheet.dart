import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

class ProfileBottomSheet {
  static Future<void> showNehoChatHomeGlassBottomSheet({
    required BuildContext context,
    required Widget child,
    double? height,
    bool closeHide = false,
    String? title,
    String? subtitle,
  })
  async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (navigatorContext) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;

        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: GlassContainer(
            height: height,
            width: MediaQuery.of(context).size.width,


            gradient: LinearGradient(
              colors: [Colors.white.withValues(alpha: 0.6), Colors.white.withValues(alpha: 0.4), Colors.white.withValues(alpha: 0.2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),


            borderGradient: LinearGradient(
              colors: [
                Colors.white.withValues(alpha: 0.4),
                Colors.white.withValues(alpha: 0.2),
                Colors.transparent,
                Colors.white.withValues(alpha: 0.4),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              stops: const [0.0, 0.5, 0.6, 1.0],
            ),

            blur: 10.0,
            borderWidth: 1,
            shadowColor: Colors.transparent,
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),

            child: Column(
              children: [

                Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 2),
                  child: Container(
                    width: 40,
                    height: 6,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(3), color: customColors.toggleColor?.withValues(alpha: 0.6)),
                  ),
                ),


                if (!closeHide)
                  Container(
                    height: 64,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    child: Row(
                      mainAxisAlignment: title != null ? MainAxisAlignment.spaceBetween : MainAxisAlignment.end,
                      children: [
                        if (title != null)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomBaseTextWidget(
                                title: title,
                                titleColor: customColors.onBoardTitleColor,
                                fontFamily: FontConstant.archivoMedium,
                                fontSize: 20,
                              ),
                              if (subtitle != null)
                                CustomBaseTextWidget(
                                  title: subtitle,
                                  titleColor: customColors.onBoardDescColor,
                                  fontFamily: FontConstant.archivoMedium,
                                  fontSize: 14,
                                ).paddingOnly(top: 4),
                            ],
                          ),

                        NehoCustomGlassEffectButton2(onTap: () => Navigator.pop(navigatorContext), imagePath: ImageConstants.closeIcon),
                      ],
                    ),
                  )
                else
                  const SizedBox(height: 16),


                Expanded(
                  child: SingleChildScrollView(padding: const EdgeInsets.symmetric(horizontal: 16), child: child),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}