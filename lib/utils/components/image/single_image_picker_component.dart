import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class SingleImagePickerFormField extends StatelessWidget {
  final Rx<File?> image;
  final Future<void> Function() onPickImage;
  final VoidCallback onRemoveImage;
  final String? Function(File?)? validator;
  final double? size;
  final String? imageUrl;

  const SingleImagePickerFormField({
    super.key,
    required this.image,
    required this.onPickImage,
    required this.onRemoveImage,
    this.validator,
    this.size,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final boxSize = size ?? sizer.w(107);

    return FormField<File?>(
      validator: (_) => validator?.call(image.value),
      builder: (FormFieldState<File?> field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(
              () =>
                  image.value == null && (imageUrl == null || imageUrl!.isEmpty)
                      // ================= PICK IMAGE =================
                      ? GestureDetector(
                        onTap: () async {
                          await onPickImage();
                          field.didChange(image.value);
                        },
                        child: Container(
                          width: boxSize,
                          height: boxSize,
                          decoration: BoxDecoration(
                            color: AppColor.white,
                            borderRadius: BorderRadius.circular(sizer.w(17)),
                            border: Border.all(
                              color:
                                  field.hasError
                                      ? AppColor.redIcon
                                      : AppColor.textfieldColor,
                              width: 1.5,
                            ),
                          ),
                          child: SvgPicture.asset(
                            AppSvg.addIcon,
                            fit: BoxFit.scaleDown,
                          ),
                        ),
                      )
                      // ================= IMAGE PREVIEW =================
                      : Stack(
                        children: [
                          Container(
                            width: boxSize,
                            height: boxSize,
                            decoration: BoxDecoration(
                              color: AppColor.white,
                              borderRadius: BorderRadius.circular(sizer.w(17)),
                              border: Border.all(
                                color:
                                    field.hasError
                                        ? AppColor.redIcon
                                        : AppColor.textfieldColor,
                                width: 1.5,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(sizer.w(17)),
                              child:
                                  image.value != null
                                      ? Image.file(
                                        image.value!,
                                        width: boxSize,
                                        height: boxSize,
                                        fit: BoxFit.cover,
                                        errorBuilder: (
                                          context,
                                          error,
                                          stackTrace,
                                        ) {
                                          return Icon(Icons.error);
                                        },
                                      )
                                      : Image.network(
                                        imageUrl!,
                                        width: boxSize,
                                        height: boxSize,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) =>
                                                const Icon(Icons.error),

                                        loadingBuilder: (
                                          context,
                                          child,
                                          loadingProgress,
                                        ) {
                                          if (loadingProgress == null) {
                                            return child;
                                          }

                                          return Center(
                                            child: Container(
                                              width: sizer.w(52),
                                              height: sizer.w(52),
                                              padding: EdgeInsets.all(
                                                sizer.w(10),
                                              ),
                                              decoration: BoxDecoration(
                                                color: Colors.transparent,
                                                border: Border.all(
                                                  width: 1,
                                                  color: AppColor.black,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(100),
                                              ),
                                              child: CircularProgressIndicator(
                                                strokeWidth: 1.5,
                                                color: AppColor.containerColor2,
                                                value:
                                                    loadingProgress
                                                                .expectedTotalBytes !=
                                                            null
                                                        ? loadingProgress
                                                                .cumulativeBytesLoaded /
                                                            loadingProgress
                                                                .expectedTotalBytes!
                                                        : null,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                            ),
                          ),

                          // ❌ Remove icon
                          Positioned(
                            top: sizer.w(4),
                            right: sizer.w(4),
                            child: GestureDetector(
                              onTap: () {
                                onRemoveImage();
                                field.didChange(null);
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
                                  size: sizer.w(20),
                                  color: AppColor.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
            ),

            // ================= ERROR TEXT =================
            if (field.hasError)
              Padding(
                padding: EdgeInsets.only(top: sizer.w(6), left: sizer.w(8)),
                child: Text(
                  field.errorText ?? '',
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
}
