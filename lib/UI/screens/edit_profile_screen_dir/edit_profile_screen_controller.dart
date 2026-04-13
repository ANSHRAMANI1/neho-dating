import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart' as dio_call;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:neho_app/infrastructure/commons/constants/apis/api_constant.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';

import 'package:image_cropper/image_cropper.dart';
import '../../../infrastructure/commons/constants/app_constants.dart';
import '../../../infrastructure/commons/constants/font_constant.dart';
import '../../../infrastructure/commons/constants/image_constants.dart';
import '../../../infrastructure/commons/constants/method_constants.dart';
import '../../../infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import '../../../infrastructure/models/custome_response/edit_profile_data_model.dart';
import '../../../infrastructure/models/responses/profile_data_response_model.dart';
import '../../../infrastructure/models/responses/upload_file_response_model.dart';
import '../../../infrastructure/shared/shared_preference_service.dart';
import '../../common_widgets/common_inkwell_button.dart';
import '../../common_widgets/neho_app_theme.dart';
import '../../common_widgets/neho_custom_glass_effect_button.dart';
import '../../commons/text_widgets/base/custom_base_text_widget.dart';
import '../profile_setup_section/custom_widgets/bottom_sheet_decoration_widget.dart';
import '../profile_setup_section/profile_setup_main_controller.dart';

class EditProfileScreenController extends GetxController
    with GetTickerProviderStateMixin {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  EditProfileScreenController({required this.authenticationAPIRepository});

  RxBool profileLoader = false.obs;
  bool isUserScrolling = false;

  Rx<EditProfileDataModel?> profile = Rx<EditProfileDataModel?>(null);
  TextEditingController bio = TextEditingController();
  TextEditingController openingMove = TextEditingController();

  RxList<String> imagePathList = <String>[].obs;
  RxInt pickedImageIndex = 5.obs;
  final ImagePicker imagePicker = ImagePicker();
  RxInt imageTipCurrentIndex = 0.obs;
  Rx<PageController> imageTipPageController = PageController().obs;
  RxBool photoUploading = false.obs;
  RxBool updateProfileLoader = false.obs;

  UserDataModel? updateProfileResponseModel;
  Rx<UserDataModel> afterAPIUpdateProfileResponseModel = UserDataModel().obs;

  @override
  void onInit() {
    getProfileDataAPI(context: Get.context!);
    update();
    super.onInit();
  }

  showAddPhotoBottomSheet({required BuildContext context, String? url}) async {
    await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (navigatorContext) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return BottomSheetDecorationWidget(
          height: 270,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 8.0, bottom: 2),
                child: Container(
                  width: 40,
                  height: 6,
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.all(
                        Radius.circular(3),
                      ),
                    ),
                    color: Colors.white,
                  ),
                ),
              ),
              Container(
                height: 64,
                padding: const EdgeInsets.only(
                  right: 16,
                  left: 16,
                  bottom: 16,
                  top: 4,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: CustomBaseTextWidget(
                        title: AppConstants.addPhotosText.tr,
                        fontFamily: FontConstant.archivoMedium,
                        fontSize: 18,
                        titleColor: customColors.onBoardTitleColor,
                      ),
                    ),
                    NehoCustomGlassEffectButton(
                      onTap: () {
                        Navigator.pop(navigatorContext);
                      },
                      imagePath: ImageConstants.closeIcon,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomInkWell(
                        onTap: () async {
                          Navigator.pop(navigatorContext);
                          XFile? pickedFile = await imagePicker.pickImage(
                            source: ImageSource.gallery,
                          );
                          if (pickedFile != null) {
                            if (context.mounted) {
                              final croppedFile = await ImageCropper()
                                  .cropImage(
                                    sourcePath: pickedFile.path,
                                    compressFormat: ImageCompressFormat.png,
                                    compressQuality: 70,
                                    uiSettings: [
                                      AndroidUiSettings(
                                        toolbarTitle: 'Crop Image',
                                        toolbarColor: customColors.brandColor,
                                        toolbarWidgetColor:
                                            customColors.onBoardTitleColor,
                                        initAspectRatio:
                                            CropAspectRatioPreset.square,
                                        lockAspectRatio: false,
                                        aspectRatioPresets: [
                                          CropAspectRatioPreset.original,
                                          CropAspectRatioPreset.square,
                                          CropAspectRatioPreset.ratio4x3,
                                          CropAspectRatioPresetCustom(),
                                        ],
                                      ),
                                      IOSUiSettings(
                                        title: 'Crop Image',
                                        aspectRatioPresets: [
                                          CropAspectRatioPreset.original,
                                          CropAspectRatioPreset.square,
                                          CropAspectRatioPreset.ratio4x3,
                                          CropAspectRatioPresetCustom(),
                                        ],
                                      ),
                                    ],
                                  );
                              if (croppedFile != null) {
                                if (context.mounted) {
                                  imagePathList.replaceRange(
                                    pickedImageIndex.value,
                                    pickedImageIndex.value + 1,
                                    [croppedFile.path],
                                  );
                                  update();
                                  if (context.mounted) {
                                    String? publicUrl =
                                        await processAnalysisResult(
                                          croppedFile.path,
                                          context,
                                        );
                                    log("User publiuc url list ==>$publicUrl");
                                    if (context.mounted) {
                                      if (publicUrl != null &&
                                          publicUrl.isNotEmpty) {
                                        imagePathList[pickedImageIndex.value] =
                                            publicUrl;
                                        update();
                                        log("imagePathList1 : $imagePathList");
                                        callUpdateProfileAPI(
                                          context: context,
                                          updateProfileRequestModel: {
                                            "photos_url": imagePathList,
                                          },
                                          url: url,
                                        );
                                      }
                                    }
                                  }
                                }
                              }
                            }
                          } else {
                            log("please pick again");
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Container(
                            width: double.infinity,
                            height: 56,
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.all(
                                  Radius.circular(16),
                                ),
                              ),
                              color: customColors.toggleColor,
                            ),
                            child: Center(
                              child: CustomBaseTextWidget(
                                title: AppConstants.uploadPhotoText.tr,
                                titleColor: customColors.onBoardTitleColor,
                                fontFamily: FontConstant.archivoMedium,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                      CustomInkWell(
                        onTap: () async {
                          Navigator.pop(navigatorContext);
                          XFile? pickedFile = await imagePicker.pickImage(
                            source: ImageSource.camera,
                          );
                          if (pickedFile != null) {
                            if (context.mounted) {
                              final croppedFile = await ImageCropper()
                                  .cropImage(
                                    sourcePath: pickedFile.path,
                                    compressFormat: ImageCompressFormat.png,
                                    compressQuality: 70,
                                    uiSettings: [
                                      AndroidUiSettings(
                                        toolbarTitle: 'Crop Image',
                                        toolbarColor: customColors.brandColor,
                                        toolbarWidgetColor:
                                            customColors.onBoardTitleColor,
                                        initAspectRatio:
                                            CropAspectRatioPreset.square,
                                        lockAspectRatio: false,
                                        aspectRatioPresets: [
                                          CropAspectRatioPreset.original,
                                          CropAspectRatioPreset.square,
                                          CropAspectRatioPreset.ratio4x3,
                                          CropAspectRatioPresetCustom(),
                                        ],
                                      ),
                                      IOSUiSettings(
                                        title: 'Crop Image',
                                        aspectRatioPresets: [
                                          CropAspectRatioPreset.original,
                                          CropAspectRatioPreset.square,
                                          CropAspectRatioPreset.ratio4x3,
                                          CropAspectRatioPresetCustom(),
                                        ],
                                      ),
                                    ],
                                  );
                              if (croppedFile != null) {
                                if (context.mounted) {
                                  imagePathList.replaceRange(
                                    pickedImageIndex.value,
                                    pickedImageIndex.value + 1,
                                    [croppedFile.path],
                                  );
                                  update();
                                  if (context.mounted) {
                                    String? publicUrl =
                                        await processAnalysisResult(
                                          croppedFile.path,
                                          context,
                                        );
                                    if (context.mounted) {
                                      if (publicUrl != null &&
                                          publicUrl.isNotEmpty) {
                                        imagePathList.replaceRange(
                                          pickedImageIndex.value,
                                          pickedImageIndex.value + 1,
                                          [publicUrl],
                                        );
                                        update();
                                        log("imagePathList2 : $imagePathList");
                                        callUpdateProfileAPI(
                                          context: context,
                                          updateProfileRequestModel: {
                                            "photos_url": imagePathList,
                                          },
                                        );
                                      }
                                    }
                                  }
                                }
                              }
                            }
                          } else {
                            log("please pick again");
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Container(
                            width: double.infinity,
                            height: 56,
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.all(
                                  Radius.circular(16),
                                ),
                              ),
                              color: customColors.toggleColor,
                            ),
                            child: Center(
                              child: CustomBaseTextWidget(
                                title: AppConstants.takePhotoText.tr,
                                titleColor: customColors.onBoardTitleColor,
                                fontFamily: FontConstant.archivoMedium,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 40),
            ],
          ),
        );
      },
    );
  }

  replaceOrRemovePhotoBottomSheet({required BuildContext context}) async {
    await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (navigatorContext) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;

        return BottomSheetDecorationWidget(
          height: 270,
          child: Column(
            children: [
              /// TOP HANDLE
              Padding(
                padding: const EdgeInsets.only(top: 8.0, bottom: 2),
                child: Container(
                  width: 40,
                  height: 6,
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(3),
                    ),
                    color: Colors.white,
                  ),
                ),
              ),

              /// TITLE + CLOSE
              Container(
                height: 64,
                padding: const EdgeInsets.only(
                  right: 16,
                  left: 16,
                  bottom: 16,
                  top: 4,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: CustomBaseTextWidget(
                        title: AppConstants.replaceRetakeText.tr,
                        fontFamily: FontConstant.archivoMedium,
                        fontSize: 18,
                        titleColor: customColors.onBoardTitleColor,
                      ),
                    ),
                    NehoCustomGlassEffectButton(
                      onTap: () => Navigator.pop(navigatorContext),
                      imagePath: ImageConstants.closeIcon,
                    ),
                  ],
                ),
              ),

              /// BUTTONS
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      /// 🔄 REPLACE PHOTO
                      CustomInkWell(
                        onTap: () async {
                          Navigator.pop(navigatorContext);

                          String oldUrl = imagePathList[pickedImageIndex.value];

                          // NOW OPEN PICKER TO SELECT NEW PHOTO
                          await Future.delayed(
                            Duration(milliseconds: 200),
                          ); // smooth UI
                          showAddPhotoBottomSheet(
                            context: Get.context!,
                            url: oldUrl,
                          );
                          // DELETE OLD PHOTO FIRST
                        },

                        child: photoButton(
                          title: AppConstants.replacePhoto.tr,
                          customColors: customColors,
                        ),
                      ),

                      /// ❌ DELETE PERMANENTLY
                      CustomInkWell(
                        onTap: () async {
                          Navigator.pop(navigatorContext);

                          String url = imagePathList[pickedImageIndex.value];

                          if (url.isNotEmpty && url.startsWith("http")) {
                            bool success = await deletePhotoFromServer(
                              url,
                              Get.context!,
                            );

                            if (success) {
                              /// DELETE LOCALLY
                              imagePathList[pickedImageIndex.value] = "";

                              /// UPDATE PROFILE API
                              await callUpdateProfileAPI(
                                context: Get.context!,
                                updateProfileRequestModel: {
                                  "photos_url": imagePathList,
                                },
                              );

                              update();
                            }
                          } else {
                            /// Just remove locally (no server delete)
                            imagePathList[pickedImageIndex.value] = "";
                            update();
                          }
                        },
                        child: photoButton(
                          title: AppConstants.removePhoto.tr,
                          customColors: customColors,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 40),
            ],
          ),
        );
      },
    );
  }

  Widget photoButton({required String title, required customColors}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          color: customColors.toggleColor,
        ),
        child: Center(
          child: CustomBaseTextWidget(
            title: title,
            titleColor: customColors.onBoardTitleColor,
            fontFamily: FontConstant.archivoMedium,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Future<String?> processAnalysisResult(
    String imagePath,
    BuildContext context,
  ) async {
    photoUploading.value = true;
    update();

    log("imagePath : $imagePath");
    final dio_call.Dio dio = dio_call.Dio(
      dio_call.BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 90),
        sendTimeout: const Duration(seconds: 90),
      ),
    );

    try {
      final file = await dio_call.MultipartFile.fromFile(
        imagePath,
        filename: imagePath.split("/").last,
      );
      String accessToken = await SharedPreferenceService.getAuthToken;

      final formData = dio_call.FormData.fromMap({'file': file});

      final response = await dio.post(
        '${APIConstant.baseUrl}files/upload-file',
        data: formData,
        options: dio_call.Options(
          headers: {
            'Content-Type': 'multipart/form-data',
            "Authorization": "Bearer $accessToken",
          },
        ),
        onSendProgress: (sent, total) {
          log('Uploading: ${(sent / total * 100).toStringAsFixed(0)}%');
        },
      );

      log("response statusCode : ${response.statusCode}");

      if (response.statusCode == 200) {
        log("response data string : ${response.data.toString()}");

        UploadFileResponseModel uploadFileResponseModel =
            uploadFileResponseModelFromJson(jsonEncode(response.data));

        if (uploadFileResponseModel.publicUrl != null &&
            uploadFileResponseModel.publicUrl!.isNotEmpty) {
          photoUploading.value = false;
          update();
          return uploadFileResponseModel.publicUrl;
        } else {
          photoUploading.value = false;
          update();
          return null;
        }
      } else {
        if (context.mounted) {
          photoUploading.value = false;
          update();
          MethodConstants.showCustomToastNotification(
            context: context,
            message: AppConstants.failedUploadText.tr,
            status: 1,
            title: AppConstants.uploadPhotoText.tr,
            toastColor: Theme.of(
              context,
            ).extension<MyCustomColors>()!.errorColor!,
          );
        }
        return null;
      }
    } on dio_call.DioException catch (e) {
      photoUploading.value = false;
      update();
      if (e.type == dio_call.DioExceptionType.badResponse) {
        log("here 401");
        if (context.mounted) {
          log("here 401 2");
          bool? refreshDone = await authenticationAPIRepository
              .refreshTokenRepo(context: context);
          if (refreshDone == true) {
            if (context.mounted) {
              return processAnalysisResult(imagePath, context);
            }
          }
        }
      } else if (e.type == dio_call.DioExceptionType.connectionTimeout ||
          e.type == dio_call.DioExceptionType.receiveTimeout ||
          e.type == dio_call.DioExceptionType.sendTimeout) {
        if (context.mounted) {
          MethodConstants.showCustomToastNotification(
            context: context,
            message: AppConstants.timeoutErrorText.tr,
            status: 1,
            title: AppConstants.uploadPhotoText.tr,
            toastColor: Theme.of(
              context,
            ).extension<MyCustomColors>()!.errorColor!,
          );
        }
      } else {
        photoUploading.value = false;
        update();
        log('Error: ${e.message}');
      }
      return null;
    } catch (e) {
      photoUploading.value = false;
      update();
      log('Unexpected error: $e');
      return null;
    } finally {
      update();
    }
  }

  Future<bool> deletePhotoFromServer(
    String photoUrl,
    BuildContext context,
  ) async {
    /*final dio_call.Dio dio = dio_call.Dio(
      dio_call.BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 90),
        sendTimeout: const Duration(seconds: 90),
      ),
    );*/

    try {
      log("DELETE CALL URL: $photoUrl");

      String token = await SharedPreferenceService.getAuthToken;

      final response = await dio_call.Dio().delete(
        "${APIConstant.baseUrl}files/delete-file",
        queryParameters: {
          "file_url": photoUrl, // <-- URL in QUERY PARAM
        },
        options: dio_call.Options(
          headers: {
            "Authorization": "Bearer $token",
            "accept": "application/json",
          },
        ),
      );

      log("Delete Status: ${response.statusCode}");
      log("Delete Body: ${response.data}");

      return response.statusCode == 200;
    } on dio_call.DioException catch (e) {
      // If 401 → refresh token → retry ONCE
      if (e.response?.statusCode == 401) {
        if (context.mounted) {
          bool? refreshed = await authenticationAPIRepository.refreshTokenRepo(
            context: context,
          );
          if (refreshed == true) {
            if (context.mounted) {
              return deletePhotoFromServer(photoUrl, context);
            }
          }
        }
      }

      log("DELETE ERROR: ${e.message}");
      return false;
    }
  }

  callUpdateProfileAPI({
    required BuildContext context,
    required Map<String, dynamic> updateProfileRequestModel,
    String? url,
  }) async {
    updateProfileLoader.value = true;
    update();

    updateProfileResponseModel = await authenticationAPIRepository
        .updateProfileModelRepo(
          context: context,
          updateProfileRequestModel: updateProfileRequestModel,
        );
    if (updateProfileResponseModel != null) {
      if (url != null && url.isNotEmpty && url.startsWith("http")) {
        bool success = await deletePhotoFromServer(url, Get.context!);
        if (success) {
          imagePathList.remove(url);
          update();
        }
      }
      afterAPIUpdateProfileResponseModel.value = updateProfileResponseModel!;
      // getProfileDataAPI(context: Get.context!);
      // Get.back(result: true);
    } else {
      Get.back(result: false);
    }
    updateProfileLoader.value = false;
    update();
  }

  ProfileDataResponseModel? getProfileDataResponseModel;
  Rx<ProfileDataResponseModel> afterAPIGetProfileDataResponseModel =
      ProfileDataResponseModel().obs;
  Rx<UserDataModel> userProfileModel = UserDataModel().obs;

  getProfileDataAPI({required BuildContext context}) async {
    profileLoader.value = true;
    update();

    getProfileDataResponseModel = await authenticationAPIRepository
        .getProfileDataRepo(context: context);
    if (getProfileDataResponseModel != null) {
      afterAPIGetProfileDataResponseModel.value = getProfileDataResponseModel!;

      if (afterAPIGetProfileDataResponseModel.value.user != null) {
        userProfileModel.value =
            afterAPIGetProfileDataResponseModel.value.user!;
        update();
      }

      profileLoader.value = false;
      userProfileModel.value.howMuchProfileCompleted=afterAPIGetProfileDataResponseModel.value.user?.howMuchProfileCompleted;
      bio.text = afterAPIGetProfileDataResponseModel.value.user?.bio ?? "";
      openingMove.text =
          afterAPIGetProfileDataResponseModel
              .value
              .user
              ?.preferredOpening!
              .tr ??
          "";
      imagePathList.value = [
        ...?afterAPIGetProfileDataResponseModel.value.user?.photosUrl?.take(6),
        ...List.filled(
          6 -
              (afterAPIGetProfileDataResponseModel
                          .value
                          .user
                          ?.photosUrl
                          ?.length ??
                      0)
                  .clamp(0, 6),
          "",
        ),
      ];
      userProfileModel.refresh();
      update();
      // if (afterAPIGetProfileDataResponseModel.value.profileCompleted != null &&
      //     afterAPIGetProfileDataResponseModel.value.profileCompleted!) {
      //   profileLoader.value = false;
      //   update();
      // }
    }
  }

  // RxBool userLoader = false.obs;
  // UserDataResponseModel? getUserDataResponseModel;
  // Rx<UserDataResponseModel> afterAPIGetUserDataResponseModel = UserDataResponseModel().obs;
  // getUserDataAPI({required BuildContext context}) async {
  //   userLoader.value = true;
  //   update();
  //
  //   getUserDataResponseModel = await authenticationAPIRepository.getUserDataRepo(context: context);
  //   if (getUserDataResponseModel != null) {
  //     afterAPIGetUserDataResponseModel.value = getUserDataResponseModel!;
  //
  //     userLoader.value = false;
  //     update();
  //     // if (afterAPIGetProfileDataResponseModel.value.profileCompleted != null &&
  //     //     afterAPIGetProfileDataResponseModel.value.profileCompleted!) {
  //     //   profileLoader.value = false;
  //     //   update();
  //     // }
  //   }
  // }
}
