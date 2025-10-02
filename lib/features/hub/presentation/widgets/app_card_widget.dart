import 'package:flutter/material.dart';
import 'package:sahcaba/core/constants/app_constants.dart';
import 'package:sahcaba/core/theme/app_colors.dart';
import 'package:sahcaba/core/theme/theme_extensions.dart';
import 'package:sahcaba/features/hub/models/app_item.dart';

class AppCardWidget extends StatelessWidget {
  final AppItem appItem;
  final VoidCallback onTap;

  const AppCardWidget({super.key, required this.appItem, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: AppConstants.cardElevation,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [appItem.color.withValues(alpha: 0.7), appItem.color],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  appItem.icon,
                  size: AppConstants.iconSizeLarge,
                  color: AppColors.getContrastColor(appItem.color),
                ),
                const SizedBox(height: AppConstants.smallPadding),
                Text(
                  appItem.title,
                  style: context.textStyles.titleLarge?.copyWith(
                    color: AppColors.getContrastColor(appItem.color),
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppConstants.smallPadding),
                Text(
                  appItem.description,
                  style: context.textStyles.bodySmall?.copyWith(
                    color: AppColors.getContrastColor(
                      appItem.color,
                    ).withValues(alpha: 0.9),
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
