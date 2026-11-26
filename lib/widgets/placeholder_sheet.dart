import 'package:flutter/material.dart';
import '../models/document_models.dart';
import '../screens/aadhaar_card_screen.dart';
import '../screens/driving_license_screen.dart';
import '../screens/pan_card_screen.dart';
import '../services/local_storage_service.dart';
import '../theme/app_colors.dart';

void openIssuedDocumentView(
  BuildContext context, {
  required LocalStorageService storage,
  required IssuedDocument doc,
}) {
  final Widget screen = switch (doc.kind) {
    DocumentKind.aadhaar => AadhaarCardScreen(storage: storage, document: doc),
    DocumentKind.drivingLicense =>
      DrivingLicenseScreen(storage: storage, document: doc),
    DocumentKind.pan => PanCardScreen(storage: storage, document: doc),
  };
  Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => screen),
  );
}

/// Clean DigiLocker-styled placeholder preview for screens awaiting exact replica screenshots.
void showDocumentPlaceholderSheet(
  BuildContext context, {
  required IssuedDocument doc,
  required String photoAsset,
}) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    ),
    builder: (ctx) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFD9D9E0),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Image.asset(doc.logoAsset, fit: BoxFit.contain),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doc.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        doc.issuer,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    photoAsset,
                    width: 46,
                    height: 46,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.promoLavender,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.promoLavenderBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.verified_rounded,
                        size: 18,
                        color: AppColors.verifiedGreen,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'DigiLocker Offline Placeholder (${doc.documentNumber})',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryPurple,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ...doc.details.entries.map(
                    (e) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 122,
                            child: Text(
                              '${e.key}:',
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              e.value,
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Awaiting your exact screenshot for this document view to replace this placeholder layout 1:1.',
              style: TextStyle(fontSize: 12, color: AppColors.textMuted),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primaryPurple,
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () => Navigator.pop(ctx),
                child: const Text(
                  'Close Preview',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

void showFillerReplicaPlaceholder(
  BuildContext context, {
  required String title,
  String? subtitle,
  String? assetPath,
}) {
  showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      title: Row(
        children: [
          if (assetPath != null) ...[
            Image.asset(assetPath, width: 32, height: 32, fit: BoxFit.contain),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
      content: Text(
        subtitle ??
            'Exact replica layout for "$title" will be built once you share its reference screenshot. Offline storage is ready.',
        style: const TextStyle(fontSize: 13.5, color: AppColors.textSecondary),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text(
            'OK',
            style: TextStyle(
              color: AppColors.primaryPurple,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    ),
  );
}
