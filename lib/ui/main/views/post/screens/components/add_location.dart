import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/ui/main/views/post/screens/components/add_location_mbs.dart';
import 'package:zuvo/ui/main/views/post/screens/components/list_tile_post_info.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class AddLocationComponent extends StatelessWidget {
  AddLocationComponent({super.key});

  final List<String> locations = [
    'Tripoli, Lebanon',
    'Koura',
    'En Nakhle. Liban-Nord, Lebanon',
    'Bekaa Valley, Lebanon',
    'Baalbek, Lebanon',
    'Beirut',
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Column(
      children: [
        ListTilePostInfo(
          title: 'Add location',
          icon: HugeIcons.strokeRoundedLocation04,
          trailingIcon: LucideIcons.chevronRight,
          onTap: () {
            showModalBottomSheet(
              backgroundColor:
                  isDark
                      ? const Color.fromARGB(255, 25, 26, 28)
                      : ConstantColors.light,
              isScrollControlled: true,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              context: context,
              builder: (context) => AddLocationMbs(),
            );
          },
        ),
        SizedBox(
          height: 30,
          width: double.infinity,
          child: ListView.separated(
            shrinkWrap: true,
            physics: AlwaysScrollableScrollPhysics(),
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.zero,
            itemBuilder: (context, index) {
              return IntrinsicWidth(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: ConstantSizes.defaultSpace / 4,
                    vertical: ConstantSizes.defaultSpace / 3.5,
                  ),
                  decoration: BoxDecoration(
                    color:
                        isDark
                            ? ConstantColors.thirdly.withValues(alpha: 0.17)
                            : ConstantColors.thirdly.withValues(alpha: 0.17),
                    borderRadius: BorderRadius.circular(
                      ConstantSizes.iconXs - 8,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      locations[index],
                      maxLines: 1,
                      overflow: TextOverflow.visible,
                      style: TextStyle(
                        letterSpacing: -0.25,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'SFProDisplay',
                        color:
                            isDark
                                ? ConstantColors.textWhite
                                : ConstantColors.darkBlack,
                      ),
                    ),
                  ),
                ),
              );
            },
            separatorBuilder:
                (context, index) =>
                    SizedBox(width: ConstantSizes.spaceBtwItemsSmall / 2),
            itemCount: locations.length,
          ),
        ),
      ],
    );
  }
}
