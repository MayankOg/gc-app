import 'package:flutter/material.dart';
import '../models/document_models.dart';
import '../services/local_storage_service.dart';
import '../widgets/document_viewer_shell.dart';

class PanCardScreen extends StatelessWidget {
  const PanCardScreen({
    super.key,
    required this.storage,
    required this.document,
  });

  final LocalStorageService storage;
  final IssuedDocument document;

  @override
  Widget build(BuildContext context) {
    final profile = storage.profile;
    final d = document.details;

    return DocumentViewerShell(
      title: 'PAN Verification Record',
      storage: storage,
      document: document,
      showDidYouKnowFooter: true,
      cardChild: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/logos/ashoka_emblem_dark.png',
                  height: 52,
                  fit: BoxFit.contain,
                ),
                const Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: 26),
                    child: Text(
                      'PAN CARD',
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
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                DocumentKeyValueRow(
                  label: 'Name',
                  labelWidth: 112,
                  value: d['Name'] ?? profile.name.toUpperCase(),
                ),
                DocumentKeyValueRow(
                  label: 'Gender',
                  labelWidth: 112,
                  value: d['Gender'] ?? 'MALE',
                ),
                DocumentKeyValueRow(
                  label: 'DOB',
                  labelWidth: 112,
                  value: d['DOB'] ?? profile.dob,
                ),
                DocumentKeyValueRow(
                  label: 'Pan Number',
                  labelWidth: 112,
                  value: d['Pan Number'] ?? document.documentNumber,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 14),
            child: Divider(height: 1, thickness: 1, color: Color(0xFFF0F0F5)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 22),
            child: Align(
              alignment: Alignment.centerLeft,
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
