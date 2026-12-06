import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';

class CategoryChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onSelected;

  const CategoryChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: SizedBox(
        width: double.infinity,
        child: FittedBox(fit: BoxFit.scaleDown, child: Text(label)),
      ),
      selected: selected,
      onSelected: (_) => onSelected(),
      showCheckmark: false,
      selectedColor: kOrange,
      backgroundColor: kCard,
      side: BorderSide.none,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.spacingXs,
        vertical: AppSizes.spacingS,
      ),
      labelPadding: EdgeInsets.zero,
      labelStyle: const TextStyle(
        color: kTextPrimary,
        fontSize: AppSizes.fontSizeChip,
      ),
    );
  }
}
