
import 'package:billy/common/widgets/dialog.dart';
import 'package:billy/common/widgets/loaders/loaders.dart';
import 'package:billy/utils/constants/image_strings.dart';
import 'package:flutter/material.dart';
  import 'package:get/get.dart';
  import 'package:image_cropper/image_cropper.dart';
  import 'package:image_picker/image_picker.dart';
import 'package:velocity_x/velocity_x.dart';


class CropAspectRatioPresetCustom implements CropAspectRatioPresetData {
  @override
  (int, int)? get data => (2, 3);

  @override
  String get name => '2x3 (customized)';
}

class PickerImageWidget  {
  final ImagePicker picker = ImagePicker();
  Future<XFile?> pickImage({bool isGallery = true, bool croppable = false}) async {
    XFile? image;
    try {
      final source = isGallery ? ImageSource.gallery : ImageSource.camera;
      final XFile? pickedFile = await picker.pickImage(source: source);
      if (pickedFile != null) {
        if (croppable) {
          image = await croppImage(pickedFile);
        } else{
          image = XFile(pickedFile.path);
        }
      }
    } catch (e) {
      Get.snackbar('error', e.toString());
    }
    return image;
  }


  // crop an image
  Future<XFile?> croppImage(XFile imageFile) async {
    final CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: imageFile.path,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Cropper',
          toolbarColor: Colors.deepOrange,
          toolbarWidgetColor: Colors.white,
          aspectRatioPresets: [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
            CropAspectRatioPresetCustom(),
          ],
        ),
        IOSUiSettings(
          title: 'Cropper',
          aspectRatioPresets: [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
            CropAspectRatioPresetCustom(), // IMPORTANT: iOS supports only one custom aspect ratio in preset list
          ],
        ),
        WebUiSettings(
          context: Get.context!,
        ),
      ],
    );
    return XFile(croppedFile!.path);
  }

  getImage({required VoidCallback onCamera, required VoidCallback onGallery}) {
    return XDialog.dialog(
      child:  Container(
        height: Get.width/2.7,
        width: Get.width/2,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7.0),
          color: Colors.white,
        ),
        child: Column(
          children: [
            Text('Choisissez', style: Theme.of(Get.context!).textTheme.headlineSmall).pSymmetric(v: 10),
            Row(
              children: [
                Image.asset(XImages.noImage, width: 35),
                const SizedBox(width: 5),
                Text('Gallerie', style: Theme.of(Get.context!).textTheme.bodyMedium),
              ],
            ).pSymmetric(h: 10).onInkTap(onGallery),
            const Divider(),
            Row(
              children: [
                Image.asset(XImages.camera, width: 35),
                const SizedBox(width: 5),
                Text('Camerie', style: Theme.of(Get.context!).textTheme.bodyMedium),
              ],
            ).pSymmetric(h: 10).onInkTap(onCamera),
          ],
        ),
      )
    );
  }

  Future<String?> pickImageFrom(bool fromGallery, bool croppable) async {
    XFile? image = await PickerImageWidget().pickImage(isGallery: fromGallery, croppable: croppable);
    if(image != null){
      return image.path;
    } else {
      XLoaders.errorSnackBar(title: "Une erreur inconnue s'est produite");
    }
    return null;
  }
}
