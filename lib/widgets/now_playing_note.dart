import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';

class NowPlayingNote extends StatelessWidget {
  const NowPlayingNote({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(
        AppSizes.spacingXl,
        0,
        AppSizes.spacingXl,
        AppSizes.spacingXs,
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, size: AppSizes.iconXs, color: kTextFaint),
          SizedBox(width: AppSizes.spacingS),
          Expanded(
            child: Text(
              'Data TMDB (Indonesia), bisa beda dengan jadwal bioskop',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: kTextFaint,
                fontSize: AppSizes.fontSizeCaption,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
