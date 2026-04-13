import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/models/responses/partner_compatibility_response_model.dart';

class CompareProfileWidget extends StatelessWidget {
  final User user;
  final bool current;

  const CompareProfileWidget({
    super.key,
    required this.user,
    required this.current,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: current ? null : 0,
      left: current ? null : 16,
      bottom: current ? 0 : null,
      right: current ? 16 : null,
      child: Transform.rotate(
        angle: current ? 0.16 : -0.15,
        child: Container(
          width: (MediaQuery.of(context).size.width - 48) * 0.5,
          height: 212,
          decoration: ShapeDecoration(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.all(Radius.circular(12)),
            ),
            color: user.profileUrl != null && user.profileUrl!.isNotEmpty ? null : Color(0XFFFBE6FF),
            image: user.profileUrl != null && user.profileUrl!.isNotEmpty
                ? DecorationImage(
                    image: NetworkImage(user.profileUrl!),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: Stack(
            children: [
              Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    width: double.infinity,
                    height: 26,
                    decoration: ShapeDecoration(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.only(
                          bottomRight: Radius.circular(12),
                          bottomLeft: Radius.circular(12),
                        ),
                      ),
                      color: Colors.black.withValues(alpha: 0.05),
                    ),
                    child: Center(
                      child: CustomBaseTextWidget(
                        title: user.name!.split(" ").first,
                        titleColor: Color(0XFF262626),
                        fontSize: 14,
                        fontFamily: FontConstant.archivoMedium,
                      ),
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      width: double.infinity,
                      height: 84,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.black.withValues(alpha: 0.05),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomBaseTextWidget(
                                title: "DOB",
                                titleColor: Color(0XFF262626),
                                fontSize: 12,
                                fontFamily: FontConstant.archivoMedium,
                              ),
                              CustomBaseTextWidget(
                                title: DateFormat("dd/MM/yyyy").format(
                                  DateFormat(
                                    "yyyy-MM-dd",
                                  ).parse(user.dateOfBirth!),
                                ),
                                titleColor: Color(0XFF262626),
                                fontSize: 12,
                                fontFamily: FontConstant.archivoMedium,
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomBaseTextWidget(
                                title: "TOB",
                                titleColor: Color(0XFF262626),
                                fontSize: 12,
                                fontFamily: FontConstant.archivoMedium,
                              ),
                              CustomBaseTextWidget(
                                title: user.birthTime,
                                titleColor: Color(0XFF262626),
                                fontSize: 12,
                                fontFamily: FontConstant.archivoMedium,
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomBaseTextWidget(
                                title: "Place",
                                titleColor: Color(0XFF262626),
                                fontSize: 12,
                                fontFamily: FontConstant.archivoMedium,
                              ),
                              CustomBaseTextWidget(
                                title: user.placeOfBirth!.split(",").first,
                                titleColor: Color(0XFF262626),
                                fontSize: 12,
                                fontFamily: FontConstant.archivoMedium,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              user.profileUrl!.isNotEmpty
                  ? Container()
                  : Align(
                      alignment: Alignment.topCenter,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 32.0),
                        child: SizedBox(
                          width: 84,
                          height: 84,
                          child: Image.asset(
                            user.gender != null && user.gender == "Male"
                                ? ImageConstants.maleCompare
                                : ImageConstants.femaleCompare,
                          ),
                        ),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
