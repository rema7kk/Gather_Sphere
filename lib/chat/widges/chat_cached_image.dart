import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../chat_colors.dart';

class AppCachedProfileImage extends StatelessWidget {
  final String? imageUrl;
  final double? width;
  final double? height;
  String? fullName;
  final double? radius;
  final Color? backColor;

  AppCachedProfileImage({
    super.key,
    this.imageUrl,
    this.radius,
    this.width,
    this.height,
    this.fullName,
    this.backColor,
  });

  @override
  Widget build(BuildContext context) {
    fullName = (fullName?.isEmpty ?? true) ? 'No': fullName;
    return imageUrl != null && imageUrl?.isNotEmpty == true
        ? ClipRRect(
            borderRadius: BorderRadius.circular(radius ?? 12),
            child: CachedNetworkImage(
              imageUrl: imageUrl!,
              width: width ?? 50,
              height: height ?? 50,
              fit: BoxFit.cover,
              placeholder: (context, url) => placeHolder(true),
              errorWidget: (context, url, error) {
                return placeHolder();
              },
            ),
          )
        : placeHolder();
  }

  Widget placeHolder([bool isLoading = false]) {
    return Skeletonizer(
      enabled: isLoading,
      effect: ShimmerEffect(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
      ),
      child: Container(
        width: width ?? 50,
        height: height ?? 50,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: backColor ?? ChatColors.white.withOpacity(0.7),
          shape: BoxShape.circle,
        ),
        // padding: const EdgeInsets.only(top: 2),
        child: Text(
          (fullName ?? 'No')[0].toUpperCase(),
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: ChatColors.primaryColor,
            // color: Theme.of(Get.context!).primaryColorLight,
          ),
        ),
      ),
    );
  }
}
