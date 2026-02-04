import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:push_notification/constants/app_font_spec_constant.dart';

class OverlapAvatarWidget extends StatelessWidget {
  final List<Map<String, String>> users;
  final int maxVisible;
  final double size;
  final double overlapOffset;

  const OverlapAvatarWidget({super.key, required this.users, this.maxVisible = 5, this.size = 40, this.overlapOffset = 12});

  @override
  Widget build(BuildContext context) {
    if (users.isEmpty) return const SizedBox.shrink();

    final visibleCount = users.length > maxVisible ? maxVisible - 1 : users.length;
    final remainingCount = users.length - visibleCount;

    final width = size + (visibleCount - 1 + (remainingCount > 0 ? 1 : 0)) * overlapOffset;

    return SizedBox(
      width: width,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ...List.generate(visibleCount, (index) {
            return Positioned(left: index * overlapOffset, top: 0, child: avatar(users[index], size));
          }),

          if (remainingCount > 0) Positioned(left: visibleCount * overlapOffset, top: 0, child: countIndicator(remainingCount, size)),
        ],
      ),
    );
  }

  Widget avatar(Map<String, String> user, double size) {
    final name = user['name'] ?? '';
    final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(width: 2, color: Colors.white), color: Colors.grey.shade300),
      child: Center(child: AutoSizeText(initial, style: AppFontSpecs.body.adaptive(isTextBold: true))),
    );
  }

  Widget countIndicator(int count, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(width: 2, color: Colors.white), color: Colors.grey.shade500),
      child: Center(child: AutoSizeText('$count+', style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold))),
    );
  }
}
