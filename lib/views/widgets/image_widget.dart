
import 'package:flutter/material.dart';

import '../../utils/constants/app_colors.dart';

class ImageWidget extends StatelessWidget {
  final String? imageUrl;
  final double height;

  const ImageWidget({
    super.key,
    this.imageUrl,
    this.height = 200,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: imageUrl != null && imageUrl!.isNotEmpty
          ? Image.network(
              imageUrl!,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return _showPlaceholder();
              },
            )
          : _showPlaceholder(),
    );
  }

  Widget _showPlaceholder() {
    return const Center(
      child: Icon(
        Icons.image_not_supported,
        size: 40,
        color: AppColors.primary,
      ),
    );
  }
}
