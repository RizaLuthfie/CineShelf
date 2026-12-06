import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';
import '../models/cast_member.dart';
import 'cast_card.dart';
import 'section_title.dart';

class DetailCastSection extends StatelessWidget {
  final List<CastMember> cast;

  const DetailCastSection({super.key, required this.cast});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(text: AppStrings.castTitle),
        const SizedBox(height: AppSizes.spacingM),
        SizedBox(
          height: AppSizes.castListHeight,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: cast.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: AppSizes.spacingM),
                child: CastCard(member: cast[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}
