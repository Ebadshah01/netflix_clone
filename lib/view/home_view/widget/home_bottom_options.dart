import 'package:flutter/material.dart';
import 'package:netflix/resources/theme/color_scheme.dart';
import 'package:provider/provider.dart';
import 'package:netflix/view/home_view/view_model/home_view_model.dart';

class HomeBottomOptions extends StatelessWidget {
  const HomeBottomOptions({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HomeViewModel>(context);

    final items = [
      {'label': 'My List', 'icon': Icons.add},
      {'label': 'Play', 'icon': Icons.play_arrow},
      {'label': 'Info', 'icon': Icons.info_outline},
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(items.length, (index) {
        final isSelected = provider.selectedBottomIndex == index;

        return GestureDetector(
          onTap: () => provider.selectBottom(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            decoration: BoxDecoration(
              color: isSelected ? whiteColor : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(
                  items[index]['icon'] as IconData,
                  color: isSelected ? bgColor : whiteColor,
                ),
                const SizedBox(width: 5),
                Text(
                  items[index]['label'] as String,
                  style: TextStyle(
                    color: isSelected ? bgColor : whiteColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
