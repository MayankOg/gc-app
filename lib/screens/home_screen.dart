import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/seed_data.dart';
import '../models/document_models.dart';
import '../services/local_storage_service.dart';
import '../theme/app_colors.dart';
import '../widgets/curved_header.dart';
import '../widgets/new_in_digilocker_carousel.dart';
import '../widgets/placeholder_sheet.dart';
import 'verifiable_credential_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.storage,
    required this.onSeeAllIssued,
    required this.onOpenUmang,
  });

  final LocalStorageService storage;
  final VoidCallback onSeeAllIssued;
  final VoidCallback onOpenUmang;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final PageController _promoController = PageController(viewportFraction: 1);
  bool _showStickyBar = false;
  int _promoIndex = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
  }

  void _handleScroll() {
    final shouldShow = _scrollController.offset > 170;
    if (shouldShow != _showStickyBar) {
      setState(() => _showStickyBar = shouldShow);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_handleScroll);
    _scrollController.dispose();
    _promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.paddingOf(context).top;
    final profile = widget.storage.profile;
    final docs = widget.storage.issuedDocuments;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: _showStickyBar
          ? SystemUiOverlayStyle.dark
          : SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            SingleChildScrollView(
              controller: _scrollController,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeroAndCards(topPad, profile, docs),
                  const SizedBox(height: 18),
                  _buildPromoCarousel(),
                  const SizedBox(height: 18),
                  _buildUtilitiesSection(),
                  const SizedBox(height: 22),
                  _buildNeededDocsSection(),
                  const SizedBox(height: 18),
                  const NewInDigiLockerCarousel(),
                ],
              ),
            ),
            // Sticky white bar when scrolled past hero
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: IgnorePointer(
                ignoring: !_showStickyBar,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 180),
                  opacity: _showStickyBar ? 1 : 0,
                  child: Container(
                    padding: EdgeInsets.fromLTRB(18, topPad + 10, 18, 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Row(
                      children: [
                        DigiLockerHeaderBrand(dark: true),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroAndCards(
    double topPad,
    UserProfile profile,
    List<IssuedDocument> docs,
  ) {
    final headerHeight = topPad + 292;
    return SizedBox(
      height: headerHeight + 106,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ClipPath(
            clipper: const CurvedBottomClipper(curveHeight: 40),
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
              padding: EdgeInsets.fromLTRB(20, topPad + 10, 18, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const DigiLockerHeaderBrand(dark: false),
                  const SizedBox(height: 18),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          'Welcome, ${profile.name}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.3,
                            height: 1.15,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 52,
                        height: 52,
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            profile.photoAsset,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "DigiLocker 'Issued Documents' are at par with\noriginal documents as per IT ACT, 2000",
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.92),
                      fontSize: 13,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Issued Document',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      GestureDetector(
                        onTap: widget.onSeeAllIssued,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 9,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.headerPill,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: const Text(
                            'See All',
                            style: TextStyle(
                              color: Color(0xFF1F1654),
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Overlapping horizontal issued cards (Aadhaar, Driving License, PAN)
          Positioned(
            left: 0,
            right: 0,
            top: headerHeight - 82,
            height: 184,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              itemCount: docs.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (context, index) => _IssuedHeroCard(
                doc: docs[index],
                onTap: () => openIssuedDocumentView(
                  context,
                  storage: widget.storage,
                  doc: docs[index],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPromoCarousel() {
    return Column(
      children: [
        SizedBox(
          height: 170,
          child: PageView(
            controller: _promoController,
            physics: const BouncingScrollPhysics(),
            onPageChanged: (i) => setState(() => _promoIndex = i),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: _CredentialsWalletBanner(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          VerifiableCredentialScreen(storage: widget.storage),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: _UmangAccessBanner(onPressed: widget.onOpenUmang),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            2,
            (i) => Container(
              width: 6.5,
              height: 6.5,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _promoIndex == i
                    ? AppColors.primaryPurple.withValues(alpha: 0.75)
                    : const Color(0xFFDCDCE3),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUtilitiesSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'DigiLocker Utility',
            style: TextStyle(
              fontSize: 17.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: SeedData.utilityItems.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: 0.94,
            ),
            itemBuilder: (context, index) {
              final item = SeedData.utilityItems[index];
              return _GrayTileButton(
                item: item,
                onTap: () {
                  if (item.id == 'verifiable_credential') {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => VerifiableCredentialScreen(
                          storage: widget.storage,
                        ),
                      ),
                    );
                    return;
                  }
                  showFillerReplicaPlaceholder(
                    context,
                    title: item.title.replaceAll('\n', ' '),
                    assetPath: item.assetPath,
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNeededDocsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 18),
          child: Text(
            'Document you might need',
            style: TextStyle(
              fontSize: 17.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 128,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 18),
            itemCount: SeedData.neededDocItems.length,
            separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (context, index) {
              final item = SeedData.neededDocItems[index];
              return GestureDetector(
                onTap: () => showFillerReplicaPlaceholder(
                  context,
                  title: item.title.replaceAll('\n', ' '),
                  assetPath: item.assetPath,
                ),
                child: SizedBox(
                  width: 96,
                  child: Column(
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Image.asset(item.assetPath, fit: BoxFit.contain),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.title,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 1.25,
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _IssuedHeroCard extends StatelessWidget {
  const _IssuedHeroCard({
    required this.doc,
    required this.onTap,
  });

  final IssuedDocument doc;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 288,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.09),
              blurRadius: 14,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            // Faded watermark bottom-right
            Positioned(
              right: 12,
              bottom: 6,
              child: Opacity(
                opacity: 0.11,
                child: Image.asset(
                  doc.watermarkAsset,
                  width: 96,
                  height: 84,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 16, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 64,
                        height: 60,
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
                                fontSize: 16.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF101016),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              doc.cardNumberDisplay,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13.5,
                                color: Color(0xFF7B7B88),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Center(
                    child: Text(
                      doc.issuer,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                        height: 1.28,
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

class _CredentialsWalletBanner extends StatelessWidget {
  const _CredentialsWalletBanner({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF5F0FF), AppColors.promoLavender],
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.promoLavenderBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: -4,
            top: 10,
            bottom: 8,
            child: Image.asset(
              'assets/banners/credentials_wallet_card.png',
              fit: BoxFit.contain,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 124, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Your Credentials Wallet',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.deepActionPurple,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'All Your Identity cards in one place',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 36,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.deepActionPurple,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                    ),
                    onPressed: onPressed,
                    child: const Text(
                      'View All Credentials',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _UmangAccessBanner extends StatelessWidget {
  const _UmangAccessBanner({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: 4,
            top: 4,
            bottom: 0,
            child: Image.asset(
              'assets/banners/umang_banner_art.png',
              fit: BoxFit.contain,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 142, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Access UMANG in DigiLocker',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1D4E89),
                        height: 1.2,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Your one-stop destination for all Government services.',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                        height: 1.25,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 36,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.umangButtonOrange,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                    ),
                    onPressed: onPressed,
                    child: const Text(
                      'Access UMANG',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GrayTileButton extends StatelessWidget {
  const _GrayTileButton({
    required this.item,
    required this.onTap,
  });

  final GridTileItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Ink(
        decoration: BoxDecoration(
          color: AppColors.tileSurface,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.fromLTRB(12, 12, 10, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              item.assetPath,
              width: 34,
              height: 34,
              fit: BoxFit.contain,
            ),
            const Spacer(),
            Text(
              item.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12.5,
                height: 1.22,
                color: Color(0xFF44444F),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
