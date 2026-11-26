import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../models/document_models.dart';
import '../services/local_storage_service.dart';
import '../widgets/document_viewer_shell.dart';

class AadhaarCardScreen extends StatelessWidget {
  const AadhaarCardScreen({
    super.key,
    required this.storage,
    required this.document,
  });

  final LocalStorageService storage;
  final IssuedDocument document;

  String _qrPayload() {
    final p = storage.profile;
    return jsonEncode({
      'issuer': 'UIDAI',
      'docType': 'ADHAR',
      'name': document.details['Name'] ?? p.name,
      'dob': document.details['DOB'] ?? '2003-02-16',
      'gender': document.details['Gender'] ?? p.gender,
      'aadhaar': document.details['Aadhaar'] ?? p.aadhaarMasked,
      'address': document.details['Address'] ?? p.address,
      'verified': true,
    });
  }

  @override
  Widget build(BuildContext context) {
    final profile = storage.profile;
    final d = document.details;
    final qrPayload = _qrPayload();
    final maskedNo = d['Aadhaar'] ?? profile.aadhaarMasked;

    return DocumentViewerShell(
      title: 'Aadhaar Card',
      storage: storage,
      document: document,
      showDidYouKnowFooter: true,
      cardChild: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Emblem + Tricolor GOI + Aadhaar Logo banner
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/logos/ashoka_emblem_dark.png',
                  height: 46,
                  fit: BoxFit.contain,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Image.asset(
                    'assets/logos/aadhaar_goi_tricolor.png',
                    height: 30,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(width: 8),
                Image.asset(
                  'assets/logos/aadhaar_logo.png',
                  height: 44,
                  fit: BoxFit.contain,
                ),
              ],
            ),
          ),
          // Photo + Name / DOB / Gender / Masked Aadhaar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: Image.asset(
                    profile.photoAsset,
                    width: 92,
                    height: 108,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        d['Name'] ?? profile.name,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1E1E24),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        d['DOB'] ?? '2003-02-16',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF33333C),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        d['Gender'] ?? 'MALE',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF33333C),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        maskedNo,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1F1F26),
                          letterSpacing: 0.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, thickness: 1, color: Color(0xFFECECF1)),
          // Address block
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Address',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F1F26),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  d['Address'] ?? profile.address,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF35353F),
                    height: 1.38,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, thickness: 1, color: Color(0xFFECECF1)),
          // Powered by DigiLocker (left) + QR Tap to Zoom (right)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 18, 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Image.asset(
                      'assets/logos/powered_by_digilocker.png',
                      height: 66,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: () => showZoomedQrDialog(
                    context,
                    subtitle: maskedNo,
                    payload: qrPayload,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      QrImageView(
                        data: qrPayload,
                        version: QrVersions.auto,
                        size: 92,
                        padding: EdgeInsets.zero,
                        backgroundColor: Colors.white,
                        errorCorrectionLevel: QrErrorCorrectLevel.M,
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Tap to Zoom',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1F1F26),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Mera Aadhaar, Meri Pehchan footer banner
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 4, 28, 16),
            child: Image.asset(
              'assets/logos/aadhaar_mera_pehchan.png',
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
