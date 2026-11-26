import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/local_storage_service.dart';
import '../theme/app_colors.dart';
import '../widgets/placeholder_sheet.dart';
import 'login_screen.dart';
import 'my_profile_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key, required this.storage});

  final LocalStorageService storage;

  Future<void> _handleLogout(BuildContext context) async {
    await storage.logout();
    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (_) => LoginScreen(storage: storage, canGoBack: false),
      ),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = storage.profile;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.pageBg,
        body: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
            child: Column(
              children: [
                // Profile Card (thin crisp gray border matching screenshot)
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFC4C4CC), width: 1),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => MyProfileScreen(storage: storage),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              profile.photoAsset,
                              width: 56,
                              height: 64,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  profile.name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Row(
                                  children: [
                                    Text(
                                      'Verified',
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                    SizedBox(width: 12),
                                    Icon(
                                      Icons.verified_user_rounded,
                                      size: 15,
                                      color: Color(0xFF34A853),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.chevron_right_rounded,
                            size: 20,
                            color: Color(0xFF6B6B76),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // Group 1: Drive, My Account, Nominee, Settings
                _MenuCardContainer(
                  child: Column(
                    children: [
                      _MenuRow(
                        iconAsset: 'assets/menu/menu_drive.png',
                        label: 'Drive',
                        onTap: () => showFillerReplicaPlaceholder(
                          context,
                          title: 'Drive',
                          assetPath: 'assets/utilities/util_drive.png',
                        ),
                      ),
                      _MenuRow(
                        iconAsset: 'assets/menu/menu_my_account.png',
                        label: 'My Account',
                        onTap: () => showFillerReplicaPlaceholder(
                          context,
                          title: 'My Account',
                        ),
                      ),
                      _MenuRow(
                        iconAsset: 'assets/menu/menu_nominee.png',
                        label: 'Nominee',
                        onTap: () => showFillerReplicaPlaceholder(
                          context,
                          title: 'Nominee',
                          assetPath: 'assets/utilities/util_nominee.png',
                        ),
                      ),
                      _MenuRow(
                        iconAsset: 'assets/menu/menu_settings.png',
                        label: 'Settings',
                        showDivider: false,
                        onTap: () => showFillerReplicaPlaceholder(
                          context,
                          title: 'Settings',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                // Group 2: Scan QR, My Activity
                _MenuCardContainer(
                  child: Column(
                    children: [
                      _MenuRow(
                        iconAsset: 'assets/menu/menu_scan_qr.png',
                        label: 'Scan QR',
                        onTap: () => showFillerReplicaPlaceholder(
                          context,
                          title: 'Scan QR',
                          assetPath: 'assets/utilities/util_scan_qr.png',
                        ),
                      ),
                      _MenuRow(
                        iconAsset: 'assets/menu/menu_my_activity.png',
                        label: 'My Activity',
                        showDivider: false,
                        onTap: () => showFillerReplicaPlaceholder(
                          context,
                          title: 'My Activity',
                          subtitle: storage.activityLog
                              .take(5)
                              .map((e) => '• ${e.title} (${e.timestamp})')
                              .join('\n'),
                          assetPath: 'assets/utilities/util_my_activity.png',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                // Group 3: Need Help, About
                _MenuCardContainer(
                  child: Column(
                    children: [
                      _MenuRow(
                        iconAsset: 'assets/menu/menu_need_help.png',
                        label: 'Need Help',
                        onTap: () => showFillerReplicaPlaceholder(
                          context,
                          title: 'Need Help',
                        ),
                      ),
                      _MenuRow(
                        iconAsset: 'assets/menu/menu_about.png',
                        label: 'About',
                        showDivider: false,
                        onTap: () => showFillerReplicaPlaceholder(
                          context,
                          title: 'About DigiLocker',
                          subtitle:
                              'Offline DigiLocker Trial App for Mayank Sharma (Hathras, Uttar Pradesh).\nApp Version: 4.4.2',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                // Group 4: Switch Account, Logout
                _MenuCardContainer(
                  child: Column(
                    children: [
                      _MenuRow(
                        iconAsset: 'assets/menu/menu_switch_account.png',
                        label: 'Switch Account',
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => LoginScreen(storage: storage),
                          ),
                        ),
                      ),
                      _MenuRow(
                        iconAsset: 'assets/menu/menu_logout.png',
                        label: 'Logout',
                        isDestructive: true,
                        showDivider: false,
                        onTap: () => _handleLogout(context),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'APP VERSION : 4.4.2',
                  style: TextStyle(
                    fontSize: 13,
                    letterSpacing: 0.4,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuCardContainer extends StatelessWidget {
  const _MenuCardContainer({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE7E7EE)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.iconAsset,
    required this.label,
    required this.onTap,
    this.isDestructive = false,
    this.showDivider = true,
  });

  final String iconAsset;
  final String label;
  final VoidCallback onTap;
  final bool isDestructive;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final textColor =
        isDestructive ? AppColors.logoutRed : AppColors.textPrimary;

    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12.5),
            child: Row(
              children: [
                SizedBox(
                  width: 24,
                  height: 22,
                  child: Image.asset(
                    iconAsset,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: textColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (showDivider)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Divider(height: 1, thickness: 1, color: Color(0xFFF0F0F5)),
          ),
      ],
    );
  }
}
