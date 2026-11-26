import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../models/document_models.dart';
import '../services/local_storage_service.dart';
import '../theme/app_colors.dart';

class DocumentViewerShell extends StatelessWidget {
  const DocumentViewerShell({
    super.key,
    required this.title,
    required this.storage,
    required this.document,
    required this.cardChild,
    this.showDidYouKnowFooter = false,
  });

  final String title;
  final LocalStorageService storage;
  final IssuedDocument document;
  final Widget cardChild;
  final bool showDidYouKnowFooter;

  Future<void> _copyShareSummary(BuildContext context, {String? customText}) async {
    final holder = storage.profile.name.toUpperCase();
    final summary = customText ??
        'DigiLocker Verified ${document.title}\nName: $holder\nNumber: ${document.documentNumber}\nIssuer: ${document.issuer}';
    await Clipboard.setData(ClipboardData(text: summary));
    await storage.logActivity('Shared ${document.title}', document.documentNumber);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${document.title} summary copied for offline sharing'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showDigitalMetadata(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD9D9E0),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Row(
                children: [
                  Icon(
                    Icons.verified_rounded,
                    color: AppColors.verifiedGreen,
                    size: 22,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Document Verification Info',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _MetaLine(label: 'Document', value: document.title),
              _MetaLine(label: 'Number', value: document.documentNumber),
              _MetaLine(label: 'Issuer', value: document.issuer),
              _MetaLine(label: 'State / City', value: storage.profile.state),
              const _MetaLine(
                label: 'Legal Status',
                value: 'Valid at par with original as per IT Act, 2000',
              ),
              const _MetaLine(
                label: 'Storage Mode',
                value: 'Offline Verified Cache',
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primaryPurple,
                    shape: const StadiumBorder(),
                  ),
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Done'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = storage.profile;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: const Color(0xFFF2F2F5),
        appBar: AppBar(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          elevation: 0.5,
          shadowColor: Colors.black.withValues(alpha: 0.15),
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: Color(0xFF1F1F26),
              size: 26,
            ),
          ),
          titleSpacing: 4,
          title: Text(
            title,
            style: const TextStyle(
              color: Color(0xFF1F1F26),
              fontSize: 18.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Container(
                width: 36,
                height: 36,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF34A853),
                    width: 2,
                  ),
                ),
                child: ClipOval(
                  child: Image.asset(
                    profile.photoAsset,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: const EdgeInsets.fromLTRB(12, 14, 12, 24),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: cardChild,
              ),
              if (showDidYouKnowFooter) ...[
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEBE8FA),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Did you know?',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF6B6B76),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Indian Railways and Airports accept Digital Aadhaar through DigiLocker as valid identity proof.',
                        style: TextStyle(
                          fontSize: 13.5,
                          color: Color(0xFF42424C),
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                GestureDetector(
                  onTap: () => _copyShareSummary(
                    context,
                    customText:
                        'Check out DigiLocker — Digital Wallet for Aadhaar, Driving License & PAN!',
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Text(
                          'Tell your friends and family about DigiLocker',
                          style: TextStyle(
                            color: Color(0xFF4D6EF0),
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(
                        Icons.share_rounded,
                        size: 24,
                        color: Color(0xFF3E3E46),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 54,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  IconButton(
                    tooltip: 'DigiLocker',
                    onPressed: () => Navigator.pop(context),
                    icon: Image.asset(
                      'assets/logos/digilocker_icon_purple.png',
                      height: 22,
                      color: const Color(0xFF1F1F26),
                      colorBlendMode: BlendMode.srcIn,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Share',
                    onPressed: () => _copyShareSummary(context),
                    icon: const Icon(
                      Icons.share_rounded,
                      size: 24,
                      color: Color(0xFF3A3A44),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Verification Info',
                    onPressed: () => _showDigitalMetadata(context),
                    icon: const _StackedCardsIcon(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DocumentKeyValueRow extends StatelessWidget {
  const DocumentKeyValueRow({
    super.key,
    required this.label,
    required this.value,
    this.labelWidth = 118,
  });

  final String label;
  final String value;
  final double labelWidth;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: labelWidth,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF22222A),
                height: 1.25,
              ),
            ),
          ),
          const SizedBox(
            width: 18,
            child: Text(
              ':',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF22222A),
              ),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13.2,
                fontWeight: FontWeight.w400,
                color: Color(0xFF33333C),
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void showZoomedQrDialog(
  BuildContext context, {
  required String subtitle,
  required String payload,
}) {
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
            const Text(
              'Verified DigiLocker QR',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 13.5,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            QrImageView(
              data: payload,
              version: QrVersions.auto,
              size: 240,
              backgroundColor: Colors.white,
              errorCorrectionLevel: QrErrorCorrectLevel.M,
            ),
            const SizedBox(height: 14),
            Image.asset(
              'assets/logos/powered_by_digilocker.png',
              height: 44,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text(
                  'Close',
                  style: TextStyle(
                    color: AppColors.primaryPurple,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _StackedCardsIcon extends StatelessWidget {
  const _StackedCardsIcon();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(20, 22),
      painter: _StackedCardsPainter(),
    );
  }
}

class _StackedCardsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = const Color(0xFF2B2B34)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    canvas.drawRect(Rect.fromLTWH(2, 2, size.width - 4, 6), p);
    canvas.drawRect(Rect.fromLTWH(2, 11, size.width - 4, 6), p);
    canvas.drawLine(
      Offset(2, size.height - 1),
      Offset(size.width - 2, size.height - 1),
      p,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _MetaLine extends StatelessWidget {
  const _MetaLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 102,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
