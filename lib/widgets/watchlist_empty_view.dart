import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';

class WatchlistEmptyView extends StatelessWidget {
  const WatchlistEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.bookmark_border, color: kOrange, size: AppSizes.iconXxl),
          SizedBox(height: AppSizes.spacingL),
          Text(
            'Daftar tontonmu masih kosong',
            style: TextStyle(color: kTextMuted),
          ),
        ],
      ),
    );
  }
}
