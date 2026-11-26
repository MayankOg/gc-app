import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../models/document_models.dart';
import '../services/local_storage_service.dart';
import '../widgets/document_viewer_shell.dart';

class DrivingLicenseScreen extends StatelessWidget {
  const DrivingLicenseScreen({
    super.key,
    required this.storage,
    required this.document,
  });

  final LocalStorageService storage;
  final IssuedDocument document;

  String _qrPayload() {
    final p = storage.profile;
    return jsonEncode({
      'issuer': 'MoRTH',
      'docType': 'DRVLC',
      'name': p.name.toUpperCase(),
      'dlNo': document.details['License No.'] ?? document.documentNumber,
      'dob': document.details['DOB'] ?? '2003-02-16',
      'cov': document.details['Authorization to Drive'] ?? 'LMV,MCWG',
      'validTill': document.details['Date of Expiry'] ?? '2043-02-15',
      'state': 'Uttar Pradesh',
      'verified': true,
    });
  }

  @override
  Widget build(BuildContext context) {
    final profile = storage.profile;
    final d = document.details;
    final qrPayload = _qrPayload();
    final dlNo = d['License No.'] ?? document.documentNumber;

    final rows = <(String, String)>[
      ('NAME', d['NAME'] ?? profile.name.toUpperCase()),
      ('License No.', dlNo),
      ('Authorization\nto Drive', d['Authorization to Drive'] ?? 'LMV,MCWG'),
      ('Date of Issue', d['Date of Issue'] ?? '2023-03-02'),
      ('DOB', d['DOB'] ?? '2003-02-16'),
      ('S/W/D', d['S/W/D'] ?? profile.guardianName.toUpperCase()),
      ('BLOOD GROUP', d['BLOOD GROUP'] ?? 'O+'),
      ('Date of Expiry', d['Date of Expiry'] ?? '2043-02-15'),
      ('Permanent\nAddress', d['Permanent Address'] ?? profile.address),
      ('Present Address', d['Present Address'] ?? profile.address),
    ];

    return DocumentViewerShell(
      title: 'Driving License',
      storage: storage,
      document: document,
      cardChild: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/logos/ashoka_emblem_dark.png',
                  height: 54,
                  fit: BoxFit.contain,
                ),
                const Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: 26),
                    child: Text(
                      'Driving License',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1F1F26),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              children: rows
                  .map(
                    (row) => DocumentKeyValueRow(
                      label: row.$1,
                      value: row.$2,
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 10),
          const Divider(height: 1, thickness: 1, color: Color(0xFFDCDCE2)),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => showZoomedQrDialog(
                    context,
                    subtitle: dlNo,
                    payload: qrPayload,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      QrImageView(
                        data: qrPayload,
                        version: QrVersions.auto,
                        size: 118,
                        padding: EdgeInsets.zero,
                        backgroundColor: Colors.white,
                        errorCorrectionLevel: QrErrorCorrectLevel.M,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Tap to Zoom',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1F1F26),
                        ),
                      ),
                    ],
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: Image.asset(
                    profile.photoAsset,
                    width: 96,
                    height: 110,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: Center(
              child: Image.asset(
                'assets/logos/powered_by_digilocker.png',
                height: 76,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
