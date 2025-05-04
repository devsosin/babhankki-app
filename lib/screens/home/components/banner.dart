import 'package:babhankki_app/core/constants/api_constants.dart';
import 'package:babhankki_app/services/banner/banner_service.dart';
import 'package:babhankki_app/services/banner/dto/banner_response.dart'
    as banner_response;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BannerWidget extends ConsumerStatefulWidget {
  const BannerWidget({super.key});

  @override
  ConsumerState<BannerWidget> createState() => _BannerWidgetState();
}

class _BannerWidgetState extends ConsumerState<BannerWidget> {
  List<banner_response.Banner>? banners;
  int currentPage = 0;
  int totalPages = 0;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    _fetchBanner(ref);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _fetchBanner(WidgetRef ref) async {
    final bannerService = ref.read(bannerServiceProvider);
    final bannerResponse = await bannerService.getBanner();
    setState(() {
      banners = bannerResponse?.data.banners ?? [];
      totalPages = banners?.length ?? 0;
    });
  }

  Widget _buildBanner() {
    return Container(
      padding: EdgeInsets.all(20),
      height: 160,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
            ),
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              itemCount: banners?.length ?? 0,
              itemBuilder: (context, index) {
                final banner = banners?[index];
                return Image.network(
                  '${ApiConstants.cloudFrontUrl}${ApiConstants.imagePath}/raw/${banner?.imageKey}',
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
          Positioned(
            right: 10,
            bottom: 10,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Color(0xB2757575),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                'home.banner.pageIndicator'.tr(args: [
                  (currentPage + 1).toString(),
                  totalPages.toString()
                ]),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  // letterSpacing: -0.0025,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _buildBanner();
  }
}
