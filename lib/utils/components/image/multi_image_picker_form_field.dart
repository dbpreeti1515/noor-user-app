import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/image/app_cache_image.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class MultiImagePickerFormField extends StatelessWidget {
  final RxList<dynamic> images;
  final VoidCallback onPickImage;
  final void Function(int index) onRemoveImage;
  final String? Function(List<dynamic>?)? validator;
  final String? errorText;
  final int maxImages;

  const MultiImagePickerFormField({
    super.key,
    required this.images,
    required this.onPickImage,
    required this.onRemoveImage,
    this.validator,
    this.errorText,
    this.maxImages = 5,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return FormField<List<dynamic>>(
      validator: (_) => validator?.call(images),
      builder: (FormFieldState<List<dynamic>> field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(
              () =>
                  images.isEmpty
                      ? GestureDetector(
                        onTap: () {
                          onPickImage();
                          field.didChange(images);
                        },
                        child: Container(
                          width: sizer.w(99),
                          height: sizer.w(99),
                          decoration: BoxDecoration(
                            color: AppColor.white,
                            border: Border.all(
                              color:
                                  field.hasError
                                      ? AppColor.redIcon
                                      : AppColor.textfieldColor,
                              width: 1.5,
                            ),
                            borderRadius: BorderRadius.circular(sizer.w(17)),
                          ),
                          child: SvgPicture.asset(
                            AppSvg.addIcon,
                            fit: BoxFit.scaleDown,
                          ),
                        ),
                      )
                      : Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          ...List.generate(
                            images.length,
                            (index) => Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                    sizer.w(17),
                                  ),
                                  child: _buildImageWidget(
                                    images[index],
                                    sizer,
                                  ),
                                ),
                                Positioned(
                                  top: sizer.w(1),
                                  right: sizer.w(1),
                                  child: GestureDetector(
                                    onTap: () {
                                      onRemoveImage(index);
                                      field.didChange(images);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppColor.black.withAlpha(
                                          (.5 * 255).round(),
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                      padding: const EdgeInsets.all(4),
                                      child: Icon(
                                        Icons.close,
                                        size: sizer.w(21),
                                        color: AppColor.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (images.length < maxImages)
                            GestureDetector(
                              onTap: () {
                                onPickImage();
                                field.didChange(images);
                              },
                              child: Container(
                                width: sizer.w(107),
                                height: sizer.w(107),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(
                                    color:
                                        field.hasError
                                            ? AppColor.redIcon
                                            : Colors.grey.shade400,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: SvgPicture.asset(
                                  AppSvg.addIcon,
                                  fit: BoxFit.scaleDown,
                                ),
                              ),
                            ),
                        ],
                      ),
            ),

            if (field.hasError)
              Padding(
                padding: EdgeInsets.only(top: sizer.w(6), left: sizer.w(8)),
                child: Text(
                  field.errorText ??
                      errorText ??
                      L10n.tr.vtrUploadOneImage,
                  style: TextStyle(
                    color: AppColor.redAlert,
                    fontSize: sizer.w(12),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildImageWidget(dynamic image, AppSizer sizer) {
    if (image is File) {
      return Image.file(
        image,
        width: sizer.w(107),
        height: sizer.w(107),
        fit: BoxFit.cover,
      );
    } else if (image is String) {
      return AppCacheImage(
        image: image,
        width: sizer.w(107),
        height: sizer.w(107),
        fit: BoxFit.cover,
        isNetworkImage: true,
      );
    }
    return Container(
      width: sizer.w(107),
      height: sizer.w(107),
      color: Colors.grey,
    );
  }
}



