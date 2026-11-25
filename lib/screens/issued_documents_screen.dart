import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/document_models.dart';
import '../services/local_storage_service.dart';
import '../theme/app_colors.dart';
import '../widgets/curved_header.dart';
import '../widgets/placeholder_sheet.dart';

class IssuedDocumentsScreen extends StatefulWidget {
  const IssuedDocumentsScreen({super.key, required this.storage});

  final LocalStorageService storage;

  @override
  State<IssuedDocumentsScreen> createState() => _IssuedDocumentsScreenState();
}

class _IssuedDocumentsScreenState extends State<IssuedDocumentsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  bool _refreshing = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    if (_refreshing) return;
    setState(() => _refreshing = true);
    await widget.storage.refreshIssuedDocuments();
    await Future<void>.delayed(const Duration(milliseconds: 350));
    if (!mounted) return;
    setState(() => _refreshing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Issued documents refreshed from offline storage'),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showDocActions(IssuedDocument doc) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.visibility_outlined, color: AppColors.primaryPurple),
                title: const Text('View Document'),
                onTap: () {
                  Navigator.pop(ctx);
                  showDocumentPlaceholderSheet(
                    context,
                    doc: doc,
                    photoAsset: widget.storage.profile.photoAsset,
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.qr_code_2_rounded, color: AppColors.primaryPurple),
                title: const Text('View QR / Share (Placeholder)'),
                onTap: () {
                  Navigator.pop(ctx);
                  showFillerReplicaPlaceholder(
                    context,
                    title: '${doc.title} — Actions',
                    subtitle:
                        'Exact 3-dots menu & QR share sheet will match your screenshot once shared.',
                    assetPath: doc.logoAsset,
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.refresh_rounded, color: AppColors.primaryPurple),
                title: const Text('Refresh Document'),
                onTap: () {
                  Navigator.pop(ctx);
                  _onRefresh();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.paddingOf(context).top;
    final allDocs = widget.storage.issuedDocuments;
    final filtered = _query.trim().isEmpty
        ? allDocs
        : allDocs.where((d) {
            final q = _query.toLowerCase();
            return d.title.toLowerCase().contains(q) ||
                d.issuer.toLowerCase().contains(q) ||
                d.documentNumber.toLowerCase().contains(q);
          }).toList();

    final headerHeight = topPad + 206;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.pageBg,
        body: Column(
          children: [
            SizedBox(
              height: headerHeight + 28,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  ClipPath(
                    clipper: const CurvedBottomClipper(curveHeight: 34),
                    child: Container(
                      height: headerHeight,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [AppColors.headerTop, AppColors.headerBottom],
                        ),
                      ),
                      child: Stack(
                        children: [
                          const Positioned(
                            right: -12,
                            bottom: 24,
                            child: IssuedHeaderFolderArt(),
                          ),
                          Padding(
                            padding: EdgeInsets.fromLTRB(20, topPad + 10, 14, 0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const DigiLockerHeaderBrand(dark: false),
                                    const Spacer(),
                                    IconButton(
                                      onPressed: _onRefresh,
                                      icon: AnimatedRotation(
                                        turns: _refreshing ? 1 : 0,
                                        duration: const Duration(milliseconds: 350),
                                        child: const Icon(
                                          Icons.refresh_rounded,
                                          color: Colors.white,
                                          size: 26,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                const Text(
                                  'Issued Documents',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "DigiLocker 'Issued Documents' are at par with original\ndocuments as per IT ACT, 2000",
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.92),
                                    fontSize: 12.8,
                                    height: 1.35,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Floating Search pill overlapping the curved header bottom
                  Positioned(
                    left: 18,
                    right: 18,
                    bottom: 0,
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(26),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.10),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.search_rounded,
                            color: Color(0xFF7B7B88),
                            size: 22,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              onChanged: (v) => setState(() => _query = v),
                              style: const TextStyle(
                                fontSize: 14.5,
                                color: AppColors.textPrimary,
                              ),
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                hintText: 'Search for Documents',
                                hintStyle: TextStyle(
                                  color: Color(0xFF8C8C98),
                                  fontSize: 14.5,
                                ),
                                isDense: true,
                              ),
                            ),
                          ),
                          if (_query.isNotEmpty)
                            GestureDetector(
                              onTap: () {
                                _searchController.clear();
                                setState(() => _query = '');
                              },
                              child: const Icon(
                                Icons.close_rounded,
                                size: 19,
                                color: AppColors.textMuted,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                padding: const EdgeInsets.fromLTRB(18, 22, 18, 24),
                children: [
                  Text(
                    'My Issued Document (${filtered.length})',
                    style: const TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...filtered.map(
                    (doc) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: _IssuedDocumentTile(
                        doc: doc,
                        onTap: () => showDocumentPlaceholderSheet(
                          context,
                          doc: doc,
                          photoAsset: widget.storage.profile.photoAsset,
                        ),
                        onMore: () => _showDocActions(doc),
                      ),
                    ),
                  ),
                  if (filtered.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: const Center(
                        child: Text(
                          'No matching issued document found.',
                          style: TextStyle(color: AppColors.textSecondary),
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
  }
}

class _IssuedDocumentTile extends StatelessWidget {
  const _IssuedDocumentTile({
    required this.doc,
    required this.onTap,
    required this.onMore,
  });

  final IssuedDocument doc;
  final VoidCallback onTap;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 2,
      shadowColor: Colors.black.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 8, 14),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFF0F0F4)),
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
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF1F1F29),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      doc.issuer,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF8A8A96),
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onMore,
                icon: const Icon(
                  Icons.more_vert_rounded,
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
