import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';

class WatchlistButton extends StatelessWidget {
  final bool isInWatchlist;
  final VoidCallback onPressed;

  const WatchlistButton({
    super.key,
    required this.isInWatchlist,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(isInWatchlist ? Icons.bookmark : Icons.bookmark_border),
        label: Text(
          isInWatchlist
              ? 'Hapus dari Daftar Tonton'
              : 'Tambah ke Daftar Tonton',
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: isInWatchlist ? kCard : kOrange,
          foregroundColor: kTextPrimary,
          side: isInWatchlist ? const BorderSide(color: kOrange) : null,
          padding: const EdgeInsets.symmetric(
            vertical: AppSizes.buttonPaddingVertical,
          ),
        ),
      ),
    );
  }
}
