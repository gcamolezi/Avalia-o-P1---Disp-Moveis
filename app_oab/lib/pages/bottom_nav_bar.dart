import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const BottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      Icons.home_outlined,
      Icons.menu_book_outlined,
      Icons.bar_chart_outlined,
      Icons.person_outline,
    ];

    return Container(
      height: 66,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF0E0E0E),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: const Color(0x22F2C94C),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final selected = selectedIndex == index;

          return IconButton(
            onPressed: () => onChanged(index),
            icon: Icon(
              items[index],
              color: selected
                  ? const Color(0xFFF2C94C)
                  : Colors.white70,
              size: 22,
            ),
          );
        }),
      ),
    );
  }
}