import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/local_storage_service.dart';
import '../theme/app_colors.dart';
import '../widgets/document_viewer_shell.dart';

class VerifiableCredentialScreen extends StatefulWidget {
  const VerifiableCredentialScreen({super.key, required this.storage});

  final LocalStorageService storage;

  @override
  State<VerifiableCredentialScreen> createState() =>
      _VerifiableCredentialScreenState();
}

class _VerifiableCredentialScreenState
    extends State<VerifiableCredentialScreen> {
  bool _whyExpanded = false;
  bool _howExpanded = false;

  Future<void> _openAddCredentialSheet() async {
    final docs = widget.storage.issuedDocuments;
    final picked = await showModalBottomSheet<int>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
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
              const SizedBox(height: 14),
              const Text(
                'Generate Verifiable Credential',
                style: TextStyle(
                  fontSize: 17.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Select an offline verified document for ${widget.storage.profile.name}:',
                style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 12),
              ...List.generate(docs.length, (i) {
                final doc = docs[i];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Image.asset(
                    doc.logoAsset,
                    width: 36,
                    height: 36,
                    fit: BoxFit.contain,
                  ),
                  title: Text(
                    doc.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(doc.documentNumber),
                  trailing: const Icon(
                    Icons.add_circle_outline_rounded,
                    color: AppColors.deepActionPurple,
                  ),
                  onTap: () => Navigator.pop(ctx, i),
                );
              }),
            ],
          ),
        ),
      ),
    );

    if (picked == null) return;
    final doc = docs[picked];
    await widget.storage.addVerifiableCredential(
      title: '${doc.title} VC',
      source: 'Verified from ${doc.title}',
      docNumber: doc.documentNumber,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added "${doc.title} VC" to offline Credentials Wallet'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.storage,
      builder: (context, _) {
        final creds = widget.storage.verifiableCredentials;

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.dark,
          child: Scaffold(
            backgroundColor: const Color(0xFFFAFAFC),
            body: Stack(
              children: [
                // Subtle top-right lavender radial glow matching screenshot
                Positioned(
                  top: -90,
                  right: -70,
                  child: Container(
                    width: 340,
                    height: 340,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          const Color(0xFFCBB9FF).withValues(alpha: 0.7),
                          const Color(0xFFE7DEFF).withValues(alpha: 0.3),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                SafeArea(
                  child: Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(
                            parent: AlwaysScrollableScrollPhysics(),
                          ),
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              IconButton(
                                padding: EdgeInsets.zero,
                                alignment: Alignment.centerLeft,
                                onPressed: () => Navigator.pop(context),
                                icon: const Icon(
                                  Icons.arrow_back_rounded,
                                  color: Color(0xFF1F1F29),
                                  size: 26,
                                ),
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                'Verifiable Credential',
                                style: TextStyle(
                                  fontSize: 22.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF3E18DE),
                                ),
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                'A Verifiable Credential (VC) is a secure digital document that verifies specific information about a person or entity, such as identity, qualifications, or permissions. In DigiLocker, the VC feature allows you to store, manage, and share these credentials with full control over your data. As the credential holder, you can easily share a QR code or secure link with a verifier to confirm authenticity.',
                                style: TextStyle(
                                  fontSize: 13.8,
                                  color: Color(0xFF33333C),
                                  height: 1.44,
                                ),
                              ),
                              const SizedBox(height: 22),
                              // Hero preview card
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF0ECFD),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: const Color(0xFFE4DDFB),
                                  ),
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: Stack(
                                  children: [
                                    Positioned.fill(
                                      child: CustomPaint(
                                        painter: _HeroRingsPainter(),
                                      ),
                                    ),
                                    Column(
                                      children: [
                                        const SizedBox(height: 26),
                                        const Text(
                                          'Get a Verified Credential Now!',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 16.5,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF363642),
                                          ),
                                        ),
                                        const SizedBox(height: 20),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 38,
                                          ),
                                          child: Image.asset(
                                            'assets/banners/vc_card_stack.png',
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              if (creds.isNotEmpty) ...[
                                const SizedBox(height: 18),
                                Text(
                                  'My Verified Credentials (${creds.length})',
                                  style: const TextStyle(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                ...creds.map(
                                  (c) => Padding(
                                    padding: const EdgeInsets.only(bottom: 10),
                                    child: GestureDetector(
                                      onTap: () => showZoomedQrDialog(
                                        context,
                                        subtitle:
                                            '${c['title']} • ${c['docNumber']}',
                                        payload: jsonEncode(c),
                                      ),
                                      child: Container(
                                        padding: const EdgeInsets.all(14),
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [
                                              Color(0xFF643AF4),
                                              Color(0xFF320DF5),
                                            ],
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Row(
                                          children: [
                                            Image.asset(
                                              'assets/logos/digilocker_logo_white.png',
                                              height: 30,
                                              fit: BoxFit.contain,
                                            ),
                                            const SizedBox(width: 12),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    c['title'] ?? '',
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 14.5,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 2),
                                                  Text(
                                                    '${c['holder']} • ${c['docNumber']}',
                                                    style: TextStyle(
                                                      color: Colors.white
                                                          .withValues(
                                                            alpha: 0.9,
                                                          ),
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const Icon(
                                              Icons.qr_code_2_rounded,
                                              color: Colors.white,
                                              size: 26,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                              const SizedBox(height: 22),
                              _AccentAccordionCard(
                                title: 'Why Use Verifiable Credentials?',
                                body:
                                    '• Tamper-evident digital proofs signed cryptographically\n• Offline QR verification accepted anytime\n• Share only required identity attributes with consent',
                                expanded: _whyExpanded,
                                onToggle: () => setState(
                                  () => _whyExpanded = !_whyExpanded,
                                ),
                              ),
                              const SizedBox(height: 16),
                              _AccentAccordionCard(
                                title: 'How It Works',
                                body:
                                    '1. Pick an issued document (Aadhaar, Driving License, or PAN)\n2. DigiLocker stores your signed Verifiable Credential offline\n3. Tap the credential to share its verifiable QR code',
                                expanded: _howExpanded,
                                onToggle: () => setState(
                                  () => _howExpanded = !_howExpanded,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Pinned "+ Add Credential" pill button
                      Padding(
                        padding: const EdgeInsets.fromLTRB(26, 8, 26, 18),
                        child: Container(
                          width: double.infinity,
                          height: 52,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.deepActionPurple.withValues(
                                  alpha: 0.28,
                                ),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.deepActionPurple,
                              shape: const StadiumBorder(),
                            ),
                            onPressed: _openAddCredentialSheet,
                            icon: const Icon(
                              Icons.add_rounded,
                              color: Colors.white,
                              size: 20,
                            ),
                            label: const Text(
                              'Add Credential',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AccentAccordionCard extends StatelessWidget {
  const _AccentAccordionCard({
    required this.title,
    required this.body,
    required this.expanded,
    required this.onToggle,
  });

  final String title;
  final String body;
  final bool expanded;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 4.5,
              color: AppColors.deepActionPurple,
            ),
            Expanded(
              child: InkWell(
                onTap: onToggle,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: const TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF3E18DE),
                              ),
                            ),
                          ),
                          Icon(
                            expanded
                                ? Icons.keyboard_arrow_up_rounded
                                : Icons.keyboard_arrow_down_rounded,
                            color: const Color(0xFF5A5A66),
                            size: 26,
                          ),
                        ],
                      ),
                      if (expanded) ...[
                        const SizedBox(height: 10),
                        Text(
                          body,
                          style: const TextStyle(
                            fontSize: 13.2,
                            color: AppColors.textSecondary,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ],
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

class _HeroRingsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = const Color(0xFFE1D8FA)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    for (var i = 1; i <= 5; i++) {
      canvas.drawCircle(Offset(size.width, 8), i * 16.0, p);
      canvas.drawCircle(Offset(-10, size.height - 20), i * 18.0, p);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
