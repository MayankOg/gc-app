import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/local_storage_service.dart';
import '../theme/app_colors.dart';
import '../widgets/placeholder_sheet.dart';
import 'login_screen.dart';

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
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 26),
            child: Column(
              children: [
                // Profile Card
                _MenuCardContainer(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => showFillerReplicaPlaceholder(
                      context,
                      title: 'Profile — ${profile.name}',
                      subtitle:
                          'Mobile: +91 ${profile.mobile}\nState: ${profile.state}\nAadhaar: ${profile.aadhaarMasked}\nRTO: ${profile.rto}',
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              profile.photoAsset,
                              width: 56,
                              height: 56,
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
                                    fontSize: 16.5,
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
                                        fontSize: 13,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Icon(
                                      Icons.verified_user_rounded,
                                      size: 16,
                                      color: AppColors.verifiedGreen,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.chevron_right_rounded,
                            color: Color(0xFF757582),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Group 1: Drive, My Account, Nominee, Settings
                _MenuCardContainer(
                  child: Column(
                    children: [
                      _MenuRow(
                        icon: Icons.credit_card_outlined,
                        label: 'Drive',
                        onTap: () => showFillerReplicaPlaceholder(
                          context,
                          title: 'Drive',
                          assetPath: 'assets/utilities/util_drive.png',
                        ),
                      ),
                      _MenuRow(
                        icon: Icons.person_outline_rounded,
                        label: 'My Account',
                        onTap: () => showFillerReplicaPlaceholder(
                          context,
                          title: 'My Account',
                        ),
                      ),
                      _MenuRow(
                        icon: Icons.person_add_alt_1_outlined,
                        label: 'Nominee',
                        onTap: () => showFillerReplicaPlaceholder(
                          context,
                          title: 'Nominee',
                          assetPath: 'assets/utilities/util_nominee.png',
                        ),
                      ),
                      _MenuRow(
                        icon: Icons.settings_outlined,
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
                const SizedBox(height: 16),
                // Group 2: Scan QR, My Activity
                _MenuCardContainer(
                  child: Column(
                    children: [
                      _MenuRow(
                        icon: Icons.qr_code_scanner_rounded,
                        label: 'Scan QR',
                        onTap: () => showFillerReplicaPlaceholder(
                          context,
                          title: 'Scan QR',
                          assetPath: 'assets/utilities/util_scan_qr.png',
                        ),
                      ),
                      _MenuRow(
                        icon: Icons.monitor_heart_outlined,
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
                const SizedBox(height: 16),
                // Group 3: Need Help, About
                _MenuCardContainer(
                  child: Column(
                    children: [
                      _MenuRow(
                        icon: Icons.info_outline_rounded,
                        label: 'Need Help',
                        onTap: () => showFillerReplicaPlaceholder(
                          context,
                          title: 'Need Help',
                        ),
                      ),
                      _MenuRow(
                        icon: Icons.info_outline_rounded,
                        label: 'About',
                        showDivider: false,
                        onTap: () => showFillerReplicaPlaceholder(
                          context,
                          title: 'About DigiLocker',
                          subtitle:
                              'Offline DigiLocker Trial App for Mayank Sharma (Uttar Pradesh).\nApp Version: 4.4.2',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Group 4: Switch Account, Logout
                _MenuCardContainer(
                  child: Column(
                    children: [
                      _MenuRow(
                        icon: Icons.shuffle_rounded,
                        label: 'Switch Account',
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => LoginScreen(storage: storage),
                          ),
                        ),
                      ),
                      _MenuRow(
                        icon: Icons.logout_rounded,
                        label: 'Logout',
                        isDestructive: true,
                        showDivider: false,
                        onTap: () => _handleLogout(context),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'APP VERSION : 4.4.2',
                  style: TextStyle(
                    fontSize: 13.5,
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
        border: Border.all(color: const Color(0xFFE5E5EC)),
      ),
      child: child,
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isDestructive = false,
    this.showDivider = true,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDestructive;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? AppColors.logoutRed : AppColors.primaryPurple;
    final textColor =
        isDestructive ? AppColors.logoutRed : AppColors.textPrimary;

    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
            child: Row(
              children: [
                Icon(icon, size: 22, color: color),
                const SizedBox(width: 18),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 15.5,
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
            child: Divider(height: 1, thickness: 1, color: AppColors.divider),
          ),
      ],
    );
  }
}
