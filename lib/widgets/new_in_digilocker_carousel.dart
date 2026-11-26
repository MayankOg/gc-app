import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'placeholder_sheet.dart';

class _NewBannerSlide {
  const _NewBannerSlide({
    required this.title,
    required this.subtitle,
    required this.logoAsset,
    required this.gradientColors,
    required this.buttonTextColor,
  });

  final String title;
  final String subtitle;
  final String logoAsset;
  final List<Color> gradientColors;
  final Color buttonTextColor;
}

class NewInDigiLockerCarousel extends StatefulWidget {
  const NewInDigiLockerCarousel({super.key});

  @override
  State<NewInDigiLockerCarousel> createState() =>
      _NewInDigiLockerCarouselState();
}

class _NewInDigiLockerCarouselState extends State<NewInDigiLockerCarousel> {
  static const List<_NewBannerSlide> _slides = [
    _NewBannerSlide(
      title: 'Social Justice and\nEmpowerment Department,\nGujarat',
      subtitle: 'PHID Bus Pass',
      logoAsset: 'assets/banners/new_sje_gujarat.png',
      gradientColors: [Color(0xFF9779C3), Color(0xFF7B52BA)],
      buttonTextColor: Color(0xFF7B52BA),
    ),
    _NewBannerSlide(
      title: 'Nagaland Public Service\nCommission',
      subtitle: 'Admit cards & Marksheets',
      logoAsset: 'assets/banners/new_npsc.png',
      gradientColors: [Color(0xFF46CDD0), Color(0xFF43C4C9)],
      buttonTextColor: Color(0xFF2EA7B0),
    ),
    _NewBannerSlide(
      title: 'CBSE-2026',
      subtitle: 'Class X, 2nd Board\nExamination,\nMarksheets',
      logoAsset: 'assets/banners/new_cbse.png',
      gradientColors: [Color(0xFF47B6CA), Color(0xFF157C8D)],
      buttonTextColor: Color(0xFF1E879A),
    ),
    _NewBannerSlide(
      title: 'CBSE-2026',
      subtitle: 'Class 12th\nSupplementary\nExam Marksheet',
      logoAsset: 'assets/banners/new_cbse.png',
      gradientColors: [Color(0xFF45C2D0), Color(0xFF47C0D0)],
      buttonTextColor: Color(0xFF289EB2),
    ),
  ];

  final PageController _controller = PageController();
  int _index = 0;
  Timer? _autoPlayTimer;

  @override
  void initState() {
    super.initState();
    _autoPlayTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted || !_controller.hasClients) return;
      final next = (_index + 1) % _slides.length;
      _controller.animateToPage(
        next,
        duration: const Duration(milliseconds: 380),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _autoPlayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 18),
          child: Text(
            'New in DigiLocker',
            style: TextStyle(
              fontSize: 17.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 204,
          child: PageView.builder(
            controller: _controller,
            physics: const BouncingScrollPhysics(),
            itemCount: _slides.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (context, i) {
              final slide = _slides[i];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: slide.gradientColors,
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 102,
                        height: 102,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(6),
                        child: ClipOval(
                          child: Image.asset(
                            slide.logoAsset,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              slide.title,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              slide.subtitle,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.95),
                                fontSize: 13.5,
                                fontWeight: FontWeight.w400,
                                height: 1.25,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Material(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(8),
                                onTap: () => showFillerReplicaPlaceholder(
                                  context,
                                  title: slide.title.replaceAll('\n', ' '),
                                  subtitle:
                                      '${slide.subtitle.replaceAll('\n', ' ')} — issuer page replica will be added once reference screenshot is provided.',
                                  assetPath: slide.logoAsset,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 7,
                                  ),
                                  child: Text(
                                    'Available Now',
                                    style: TextStyle(
                                      color: slide.buttonTextColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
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
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _slides.length,
            (i) => Container(
              width: 6.5,
              height: 6.5,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _index == i
                    ? AppColors.primaryPurple.withValues(alpha: 0.75)
                    : const Color(0xFFDCDCE3),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
