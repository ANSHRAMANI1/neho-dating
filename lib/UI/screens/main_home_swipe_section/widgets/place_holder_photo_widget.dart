import 'package:flutter/material.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';

class PlaceHolderPhotoWidget extends StatelessWidget {
  const PlaceHolderPhotoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return  Container(
      width: double.infinity,
      height:
      MediaQuery.of(
        context,
      ).size.width *
          1.1,
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          borderRadius:
          BorderRadiusGeometry.all(
            Radius.circular(
              20,
            ),
          ),
          side: BorderSide(
            width: 3,
            color: customColors
                .onBoardDescColor!
                .withValues(
              alpha: 0.2,
            ),
          ),
        ),
      ),
      child: Center(
        child:
        CircularProgressIndicator(),
      ),
    );
  }
}
