import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';



class ChatProfileBottomSheet {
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
class NehoChatProfileRowTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String leadingIcon;
  final VoidCallback? onTap;

  final Color? leadingIconColor;

  final bool showTrailingIcon;

  const NehoChatProfileRowTile({
    super.key,
    required this.title,
    required this.leadingIcon,
    this.subtitle,
    this.onTap,
    this.leadingIconColor,
    this.showTrailingIcon = true,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return InkWell(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          NehoCustomGlassEffectButton(
            onTap: onTap ?? () {},
            imagePath: leadingIcon,
            iconColor: leadingIconColor,
            borderRadius: 8,
          ).paddingOnly(right: 12),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomBaseTextWidget(
                title: title,
                titleColor: customColors.onBoardTitleColor,
                fontFamily: FontConstant.archivoMedium,
                fontSize: 16,
              ),
              subtitle != null
                  ? SizedBox(
                width: MediaQuery.of(context).size.width / 100 * 55,
                child: CustomBaseTextWidget(
                  maxLine: 1,
                  title: subtitle!,
                  titleColor: customColors.onBoardDescColor,
                  fontFamily: FontConstant.archivoRegular,
                  fontSize: 12,
                ),
              )
                  : const SizedBox(),
            ],
          ),

          Spacer(),

          if (showTrailingIcon)
            SvgPicture.asset(
              ImageConstants.nextIcon,
              colorFilter: ColorFilter.mode(
                customColors.onBoardTitleColor!,
                BlendMode.srcIn,
              ),
            ).paddingSymmetric(horizontal: 15),
        ],
      ).paddingSymmetric(vertical: 12),
    );
  }
}

class ChatDataTypeTabWidget extends StatelessWidget {
  final int index;
  final int selectedIndex;
  final String text;
  final GestureTapCallback onTabTap;

  const ChatDataTypeTabWidget({
    super.key,
    required this.index,
    required this.onTabTap,
    required this.selectedIndex,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return Expanded(
      child: CustomInkWell(
        onTap: onTabTap,
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          decoration: ShapeDecoration(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.all(Radius.circular(12)),
            ),
            color: selectedIndex == index
                ? customColors.onBoardTitleColor
                : Colors.transparent,
          ),
          height: 36,
          child: Center(
            child: CustomBaseTextWidget(
              title: text,
              titleColor: selectedIndex == index
                  ? customColors.toggleColor
                  : customColors.onBoardTitleColor,
              fontSize: 14,
              fontFamily: FontConstant.archivoMedium,
            ),
          ),
        ),
      ),
    );
  }
}

Color getFileColor(String? fileType, MyCustomColors customColors) {
  if (fileType == null) return customColors.onBoardTitleColor ?? Colors.grey;

  switch (fileType.toLowerCase()) {
    case 'mp4':
    case 'mov':
    case 'avi':
      return Colors.purple;
    case 'm4a':
    case 'mp3':
    case 'wav':
      return Colors.orange;
    case 'pdf':
      return Colors.red;
    case 'doc':
    case 'docx':
      return Colors.blue;
    case 'xls':
    case 'xlsx':
      return Colors.green;
    default:
      return customColors.onBoardTitleColor ?? Colors.grey;
  }
}

String formatDate(String? dateString) {
  if (dateString == null) return "N/A";

  try {
    final date = DateTime.parse(dateString);
    return "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}";
  } catch (e) {
    return "N/A";
  }
}

void showFullImageViewer({
  required BuildContext context,
  required List<String> allImages,
  required int initialIndex,
  required MyCustomColors customColors,
}) {
  int currentImageIndex = initialIndex >= 0 ? initialIndex : 0;

  showDialog(
    context: context,
    barrierColor: Colors.black87,
    builder: (dialogContext) {
      return Material(
        color: Colors.transparent,
        child: Stack(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(dialogContext),
              child: Container(color: customColors.brandColor),
            ),

            Positioned.fill(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      NehoCustomGlassEffectButton(
                        onTap: () => Navigator.pop(dialogContext),
                        imagePath: ImageConstants.backIcon,
                      ).paddingSymmetric(horizontal: 16),
                      NehoCustomGlassEffectButton(
                        onTap: () async {
                          Get.snackbar(
                            'Download',
                            'Image download feature coming soon',
                            backgroundColor: customColors.onBoardTitleColor
                                ?.withAlpha(8),
                            colorText: customColors.toggleColor,
                            snackPosition: SnackPosition.BOTTOM,
                            margin: EdgeInsets.all(16),
                          );
                        },
                        imagePath: ImageConstants.downloadIcon,
                      ).paddingSymmetric(horizontal: 16),
                    ],
                  ).paddingOnly(top: 46, bottom: 16),

                  Expanded(
                    child: allImages.length == 1
                        ? Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          allImages[0],
                          width: 332,
                          height: 480,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => Icon(
                            Icons.broken_image,
                            size: 64,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    )
                        : StatefulBuilder(
                      builder: (imageContext, setState) {
                        return Stack(
                          alignment: Alignment.center,
                          children: [
                            Center(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  allImages[currentImageIndex],
                                  width: 332,
                                  height: 480,
                                  fit: BoxFit.contain,
                                  errorBuilder: (_, __, ___) => Icon(
                                    Icons.broken_image,
                                    size: 64,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),

                            Positioned.fill(
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  if (currentImageIndex > 0)
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          currentImageIndex--;
                                        });
                                      },
                                      child: Container(
                                        width: 100,
                                        height: 480,
                                        color: Colors.transparent,
                                        child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: Container(
                                            margin: EdgeInsets.only(
                                              left: 8,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.black
                                                  .withAlpha(5),
                                              shape: BoxShape.circle,
                                            ),
                                            child: IconButton(
                                              icon: Icon(
                                                Icons.arrow_back_ios_new,
                                                color: Colors.white,
                                              ),
                                              onPressed: () {
                                                setState(() {
                                                  currentImageIndex--;
                                                });
                                              },
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  else
                                    SizedBox(width: 100),

                                  if (currentImageIndex <
                                      allImages.length - 1)
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          currentImageIndex++;
                                        });
                                      },
                                      child: Container(
                                        width: 100,
                                        height: 480,
                                        color: Colors.transparent,
                                        child: Align(
                                          alignment:
                                          Alignment.centerRight,
                                          child: Container(
                                            margin: EdgeInsets.only(
                                              right: 8,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.black
                                                  .withAlpha(5),
                                              shape: BoxShape.circle,
                                            ),
                                            child: IconButton(
                                              icon: Icon(
                                                Icons.arrow_forward_ios,
                                                color: Colors.white,
                                              ),
                                              onPressed: () {
                                                setState(() {
                                                  currentImageIndex++;
                                                });
                                              },
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  else
                                    SizedBox(width: 100),
                                ],
                              ),
                            ),

                            Positioned(
                              top: 8,
                              right: 8,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withAlpha(6),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text(
                                  '${currentImageIndex + 1}/${allImages.length}',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}

class UrlHelper {
  static String getDomainFromUrl(String url) {
    try {
      final uri = Uri.parse(url);
      String domain = uri.host;

      if (domain.startsWith('www.')) {
        domain = domain.substring(4);
      }

      return domain;
    } catch (e) {
      return 'Link';
    }
  }

  static String getDisplayName(String url) {
    final domain = getDomainFromUrl(url);

    if (domain.contains('youtube.com') || domain.contains('youtu.be')) {
      return 'YouTube';
    } else if (domain.contains('instagram.com')) {
      return 'Instagram';
    } else if (domain.contains('twitter.com') || domain.contains('x.com')) {
      return 'Twitter';
    } else if (domain.contains('facebook.com')) {
      return 'Facebook';
    } else if (domain.contains('linkedin.com')) {
      return 'LinkedIn';
    } else if (domain.contains('github.com')) {
      return 'GitHub';
    } else if (domain.contains('medium.com')) {
      return 'Medium';
    } else if (domain.contains('reddit.com')) {
      return 'Reddit';
    } else if (domain.contains('whatsapp.com')) {
      return 'WhatsApp';
    } else if (domain.contains('telegram.org')) {
      return 'Telegram';
    } else if (domain.contains('google.com')) {
      return 'Google';
    } else {
      return domain.split('.').first[0].toUpperCase() +
          domain.split('.').first.substring(1);
    }
  }

  static IconData getIconForUrl(String url) {
    final domain = getDomainFromUrl(url);

    if (domain.contains('youtube.com') || domain.contains('youtu.be')) {
      return Icons.play_circle_outline;
    } else if (domain.contains('instagram.com')) {
      return Icons.photo_camera;
    } else if (domain.contains('twitter.com') || domain.contains('x.com')) {
      return Icons.tag;
    } else if (domain.contains('facebook.com')) {
      return Icons.facebook;
    } else if (domain.contains('linkedin.com')) {
      return Icons.work_outline;
    } else if (domain.contains('github.com')) {
      return Icons.code;
    } else if (domain.contains('whatsapp.com')) {
      return Icons.chat;
    } else if (domain.contains('telegram.org')) {
      return Icons.send;
    } else {
      return Icons.link;
    }
  }

  static Color getColorForUrl(String url) {
    final domain = getDomainFromUrl(url);

    if (domain.contains('youtube.com') || domain.contains('youtu.be')) {
      return const Color(0xFFFF0000);
    } else if (domain.contains('instagram.com')) {
      return const Color(0xFFE4405F);
    } else if (domain.contains('twitter.com') || domain.contains('x.com')) {
      return const Color(0xFF1DA1F2);
    } else if (domain.contains('facebook.com')) {
      return const Color(0xFF1877F2);
    } else if (domain.contains('linkedin.com')) {
      return const Color(0xFF0A66C2);
    } else if (domain.contains('github.com')) {
      return const Color(0xFF181717);
    } else if (domain.contains('whatsapp.com')) {
      return const Color(0xFF25D366);
    } else if (domain.contains('telegram.org')) {
      return const Color(0xFF0088CC);
    } else {
      return const Color(0xFF6C63FF);
    }
  }
}
