import 'package:flutter/material.dart';
import 'package:neho_app/infrastructure/commons/constants/color_constants.dart';

class CommonLoader extends StatelessWidget {
  const CommonLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color: ColorConstants.primaryColor,
      ),
    );
  }
}
