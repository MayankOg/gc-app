import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../services/local_storage_service.dart';
import '../theme/app_colors.dart';
import '../widgets/curved_header.dart';
import '../widgets/placeholder_sheet.dart';

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({super.key, required this.storage});

  final LocalStorageService storage;

  void _showVCardDialog(BuildContext context) {
    final p = storage.profile;
    final vcard = [
      'BEGIN:VCARD',
      'VERSION:3.0',
      'FN:${p.name}',
      'TEL;TYPE=CELL:+91${p.mobile}',
      if (p.email != null && p.email!.isNotEmpty) 'EMAIL:${p.email}',
      'ADR;TYPE=HOME:;;${p.address.replaceAll('\n', ' ')}',
      'NOTE:DigiLocker Verified Profile',
      'END:VCARD',
    ].join('\n');

    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 20, 22, 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${p.name} — vCard',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '+91 ${p.mobile}',
                style: const TextStyle(
                  fontSize: 13.5,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
              QrImageView(
                data: vcard,
                version: QrVersions.auto,
                size: 220,
                backgroundColor: Colors.white,
              ),
              const SizedBox(height: 14),
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text(
                  'Close',
                  style: TextStyle(
                    color: AppColors.primaryPurple,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _editFieldDialog(
    BuildContext context, {
    required String title,
    required String initialValue,
    required String hint,
    required TextInputType keyboardType,
    required Future<void> Function(String value) onSave,
  }) async {
    final controller = TextEditingController(text: initialValue);
    final saved = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        content: TextField(
          controller: controller,
          keyboardType: keyboardType,
          autofocus: true,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primaryPurple,
            ),
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (saved != null && saved.isNotEmpty) {
      await onSave(saved);
    }
  }

  Future<void> _shareProfile(BuildContext context) async {
    final p = storage.profile;
    final text = 'DigiLocker Verified Profile\nName: ${p.name}\nMobile: ${p.mobile}\nDOB: ${p.dob}';
    await Clipboard.setData(ClipboardData(text: text));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profile details copied for offline sharing'),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.paddingOf(context).top;

    return ListenableBuilder(
      listenable: storage,
      builder: (context, _) {
        final profile = storage.profile;
        final headerHeight = topPad + 160;

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light,
          child: Scaffold(
            backgroundColor: AppColors.pageBg,
            body: SingleChildScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              padding: const EdgeInsets.only(bottom: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Curved Header + overlapping big circular portrait
                  SizedBox(
                    height: headerHeight + 56,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        ClipPath(
                          clipper: const CurvedBottomClipper(curveHeight: 38),
                          child: Container(
                            height: headerHeight,
                            width: double.infinity,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  AppColors.headerTop,
                                  AppColors.headerBottom,
                                ],
                              ),
                            ),
                            padding: EdgeInsets.fromLTRB(8, topPad + 8, 8, 0),
                            child: Align(
                              alignment: Alignment.topCenter,
                              child: SizedBox(
                                height: 48,
                                child: Row(
                                  children: [
                                    IconButton(
                                      onPressed: () => Navigator.pop(context),
                                      icon: const Icon(
                                        Icons.arrow_back_rounded,
                                        color: Colors.white,
                                        size: 25,
                                      ),
                                    ),
                                    const Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.only(left: 26),
                                        child: Text(
                                          'My Profile',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () {
                                        storage.refreshIssuedDocuments();
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Profile synced offline',
                                            ),
                                            behavior: SnackBarBehavior.floating,
                                            duration: Duration(seconds: 1),
                                          ),
                                        );
                                      },
                                      icon: const Icon(
                                        Icons.refresh_rounded,
                                        color: Colors.white,
                                        size: 24,
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () => _shareProfile(context),
                                      icon: const Icon(
                                        Icons.share_outlined,
                                        color: Colors.white,
                                        size: 23,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: Center(
                            child: Container(
                              width: 122,
                              height: 122,
                              padding: const EdgeInsets.all(4.5),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.14),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: ClipOval(
                                child: Image.asset(
                                  profile.photoAsset,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Center(
                    child: Text(
                      profile.name,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF101016),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4.5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF34A853),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.check_circle_outline_rounded,
                            size: 13.5,
                            color: Colors.white,
                          ),
                          SizedBox(width: 5),
                          Text(
                            'Verified',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: Material(
                      color: const Color(0xFFE9EFF8),
                      borderRadius: BorderRadius.circular(24),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(24),
                        onTap: () => _showVCardDialog(context),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 11,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Generate vCard',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF1E222B),
                                ),
                              ),
                              SizedBox(width: 12),
                              Icon(
                                Icons.qr_code_2_rounded,
                                size: 21,
                                color: Color(0xFF4B4E5A),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Details Card (DOB, Gender, Mobile, Email)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 12,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          _ProfileDetailRow(
                            label: 'DOB',
                            valueWidget: Text(
                              profile.dob,
                              style: const TextStyle(
                                fontSize: 15,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          const _ProfileDivider(),
                          _ProfileDetailRow(
                            label: 'Gender',
                            valueWidget: Text(
                              profile.gender == 'MALE' ? 'Male' : profile.gender,
                              style: const TextStyle(
                                fontSize: 15,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          const _ProfileDivider(),
                          _ProfileDetailRow(
                            label: 'Mobile',
                            valueWidget: Text(
                              profile.mobile,
                              style: const TextStyle(
                                fontSize: 15,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            trailing: GestureDetector(
                              onTap: () => _editFieldDialog(
                                context,
                                title: 'Update Mobile Number',
                                initialValue: profile.mobile,
                                hint: '10-digit mobile number',
                                keyboardType: TextInputType.phone,
                                onSave: storage.updateMobile,
                              ),
                              child: const Icon(
                                Icons.edit_square,
                                size: 20,
                                color: Color(0xFF7B7B88),
                              ),
                            ),
                          ),
                          const _ProfileDivider(),
                          _ProfileDetailRow(
                            label: 'Email',
                            showDivider: false,
                            valueWidget: (profile.email == null ||
                                    profile.email!.isEmpty)
                                ? Align(
                                    alignment: Alignment.centerLeft,
                                    child: GestureDetector(
                                      onTap: () => _editFieldDialog(
                                        context,
                                        title: 'Add Email Address',
                                        initialValue: '',
                                        hint: 'mayank@example.com',
                                        keyboardType:
                                            TextInputType.emailAddress,
                                        onSave: storage.updateEmail,
                                      ),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 18,
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.primaryPurple,
                                          borderRadius:
                                              BorderRadius.circular(18),
                                        ),
                                        child: const Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              'Add Email',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12.5,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            SizedBox(width: 8),
                                            Icon(
                                              Icons.chevron_right_rounded,
                                              size: 16,
                                              color: Colors.white,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  )
                                : Text(
                                    profile.email!,
                                    style: const TextStyle(
                                      fontSize: 14.5,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                            trailing: (profile.email != null &&
                                    profile.email!.isNotEmpty)
                                ? GestureDetector(
                                    onTap: () => _editFieldDialog(
                                      context,
                                      title: 'Update Email Address',
                                      initialValue: profile.email!,
                                      hint: 'mayank@example.com',
                                      keyboardType: TextInputType.emailAddress,
                                      onSave: storage.updateEmail,
                                    ),
                                    child: const Icon(
                                      Icons.edit_square,
                                      size: 20,
                                      color: Color(0xFF7B7B88),
                                    ),
                                  )
                                : null,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 18),
                    child: Text(
                      'Quick Links',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 44,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      children: [
                        _QuickLinkPill(
                          iconAsset: 'assets/menu/menu_my_account.png',
                          label: 'My Account',
                          onTap: () => showFillerReplicaPlaceholder(
                            context,
                            title: 'My Account',
                          ),
                        ),
                        const SizedBox(width: 10),
                        _QuickLinkPill(
                          iconAsset: 'assets/menu/menu_nominee.png',
                          label: 'Nominee',
                          onTap: () => showFillerReplicaPlaceholder(
                            context,
                            title: 'Nominee',
                            assetPath: 'assets/utilities/util_nominee.png',
                          ),
                        ),
                        const SizedBox(width: 10),
                        _QuickLinkPill(
                          iconAsset: 'assets/menu/menu_my_activity.png',
                          label: 'My Activity',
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
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ProfileDetailRow extends StatelessWidget {
  const _ProfileDetailRow({
    required this.label,
    required this.valueWidget,
    this.trailing,
    this.showDivider = true,
  });

  final String label;
  final Widget valueWidget;
  final Widget? trailing;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      child: Row(
        children: [
          SizedBox(
            width: 96,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1F1F29),
              ),
            ),
          ),
          Expanded(child: valueWidget),
          if (trailing != null) ...[
            const SizedBox(width: 8),
            trailing!,
          ],
        ],
      ),
    );
  }
}

class _ProfileDivider extends StatelessWidget {
  const _ProfileDivider();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Divider(height: 1, thickness: 1, color: Color(0xFFF0F0F5)),
    );
  }
}

class _QuickLinkPill extends StatelessWidget {
  const _QuickLinkPill({
    required this.iconAsset,
    required this.label,
    required this.onTap,
  });

  final String iconAsset;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const StadiumBorder(
        side: BorderSide(color: Color(0xFFB5B5C0)),
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                iconAsset,
                width: 18,
                height: 18,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF6B6B76),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
