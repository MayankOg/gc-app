import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class DigiLockerBottomNav extends StatelessWidget {
  const DigiLockerBottomNav({
    super.key,
    required this.currentIndex,
    required this.onSelectTab,
    required this.onTapUmang,
  });

  final int currentIndex;
  final ValueChanged<int> onSelectTab;
  final VoidCallback onTapUmang;

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      padding: EdgeInsets.only(top: 6, bottom: bottomPadding > 0 ? bottomPadding : 8),
      child: SizedBox(
        height: 54,
        child: Row(
          children: [
            Expanded(
              child: _NavTabButton(
                label: 'Home',
                active: currentIndex == 0,
                onTap: () => onSelectTab(0),
                iconBuilder: (active) => Image.asset(
                  'assets/logos/digilocker_icon_purple.png',
                  height: 22,
                  color: active ? AppColors.primaryPurple : const Color(0xFF222222),
                  colorBlendMode: active ? BlendMode.srcIn : BlendMode.srcIn,
                ),
              ),
            ),
            Expanded(
              child: _NavTabButton(
                label: 'Search',
                active: currentIndex == 1,
                onTap: () => onSelectTab(1),
                iconBuilder: (active) => Icon(
                  Icons.search_rounded,
                  size: 25,
                  color: active ? AppColors.primaryPurple : const Color(0xFF222222),
                ),
              ),
            ),
            Expanded(
              child: _NavTabButton(
                label: 'Issued',
                active: currentIndex == 2,
                onTap: () => onSelectTab(2),
                iconBuilder: (active) => Icon(
                  Icons.workspace_premium_outlined,
                  size: 24,
                  color: active ? AppColors.primaryPurple : const Color(0xFF222222),
                ),
              ),
            ),
            Expanded(
              child: _NavTabButton(
                label: 'Menu',
                active: currentIndex == 3,
                onTap: () => onSelectTab(3),
                iconBuilder: (active) => Icon(
                  Icons.person_outline_rounded,
                  size: 25,
                  color: active ? AppColors.primaryPurple : const Color(0xFF222222),
                ),
              ),
            ),
            GestureDetector(
              onTap: onTapUmang,
              child: Container(
                height: 46,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: const BoxDecoration(
                  color: AppColors.umangOrange,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    bottomLeft: Radius.circular(10),
                  ),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'UMANG',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavTabButton extends StatelessWidget {
  const _NavTabButton({
    required this.label,
    required this.active,
    required this.onTap,
    required this.iconBuilder,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;
  final Widget Function(bool active) iconBuilder;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          iconBuilder(active),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: active ? FontWeight.w600 : FontWeight.w500,
              color: active ? AppColors.primaryPurple : const Color(0xFF222222),
            ),
          ),
        ],
      ),
    );
  }
}
