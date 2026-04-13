import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:neho_app/UI/common_widgets/custom_toast_widget.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';

class MethodConstants {




  static Future<LocationModel?> handleLocationData() async {
    final GeolocatorPlatform geolocatorPlatform = GeolocatorPlatform.instance;
    final hasPermission = await geolocatorPlatform.checkPermission();
    if(hasPermission == LocationPermission.always || hasPermission == LocationPermission.whileInUse) {
      Position position = await geolocatorPlatform.getCurrentPosition();
      List<Placemark> placeMarks = await placemarkFromCoordinates(position.latitude, position.longitude);
      log("placeMarks : ${placeMarks.first.locality}, ${placeMarks.first.administrativeArea}, ${placeMarks.first.country}");
      return LocationModel(
        latitude: position.latitude,
        longitude: position.longitude,
        location: "${placeMarks.first.locality}, ${placeMarks.first.administrativeArea}, ${placeMarks.first.country}"
      );
    } else {
      return null;
    }
  }

  static String timeConversion(DateTime d) {
    Duration diff = DateTime.now().difference(d);
    if (diff.inDays == 0) {
      return "Today";
    }
    if (diff.inDays == 1) {
      return "Yesterday";
    }
    return DateFormat('MMM dd,yyyy').format(d);
  }

  static showCustomToastNotification({
    required BuildContext context,
    required String message,
    required int status,
    required String title,
    required Color toastColor,
  }) {
    showToast(
      context: context,
      status : status,
      title: title,
      message: message,
      toastColor: toastColor,
      duration: Duration(seconds: 3),
    );
  }

  static Color hexToColor(String hexString) {
    hexString = hexString.replaceFirst('#', '');
    if (hexString.length == 6) {
      hexString = 'FF$hexString';
    }
    return Color(int.parse(hexString, radix: 16));
  }

  static String colorToHex(Color color, {bool includeAlpha = false}) {
    // ignore_for_file: deprecated_member_use
    String alpha = includeAlpha
        ? color.alpha.toRadixString(16).padLeft(2, '0')
        : '';
    String red = color.red.toRadixString(16).padLeft(2, '0');
    String green = color.green.toRadixString(16).padLeft(2, '0');
    String blue = color.blue.toRadixString(16).padLeft(2, '0');
    return '#$alpha$red$green$blue'.toUpperCase();
  }

  static bool getBoolForListToCheck(List<String> list, List<String> checkList) {
    if (list.length != checkList.length) return false;

    return list.toSet().containsAll(checkList) &&
        checkList.toSet().containsAll(list);
  }
}

extension ColorExtension on String {
  toColor() {
    var hexColor = replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "FF$hexColor";
    } else {
      hexColor = "FFFFFFFF";
    }
    if (hexColor.length == 8) {
      return Color(int.parse("0x$hexColor"));
    } else {
      return Color(int.parse("0x$hexColor"));
    }
  }
}

Widget commonDivider(context, {bool noPadding = false}) {
  return Container(
    padding: noPadding
        ? EdgeInsets.zero
        : const EdgeInsets.symmetric(vertical: 24),
    margin: EdgeInsets.only(top: noPadding ? 0 : 24),
    color: Colors.grey.withValues(alpha: 0.3),
    height: 1.2,
    width: double.infinity,
  );
}
