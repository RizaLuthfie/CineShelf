import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../models/cast_member.dart';

class CastCard extends StatelessWidget {
  final CastMember member;

  const CastCard({super.key, required this.member});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSizes.castCardWidth,
      child: Column(
        children: [
          ClipOval(
            child: member.profileUrl.isEmpty
                ? _placeholder()
                : Image.network(
                    member.profileUrl,
                    width: AppSizes.castAvatarSize,
                    height: AppSizes.castAvatarSize,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return _placeholder();
                    },
                  ),
          ),
          const SizedBox(height: AppSizes.spacingS),
          Text(
            member.name,
            maxLines: AppSizes.castTextMaxLines,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: kTextPrimary,
              fontSize: AppSizes.fontSizeSmall,
            ),
          ),
          Text(
            member.character,
            maxLines: AppSizes.castTextMaxLines,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: kTextMuted,
              fontSize: AppSizes.fontSizeCaption,
            ),
          ),
        ],
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      width: AppSizes.castAvatarSize,
      height: AppSizes.castAvatarSize,
      color: kCard,
      child: const Icon(Icons.person, color: kTextMuted, size: AppSizes.iconL),
    );
  }
}
