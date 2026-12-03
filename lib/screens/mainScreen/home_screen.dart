import 'package:flutter/material.dart';

import '../../controllers/app_controller.dart';
import '../../models/category.dart';
import '../../models/destination.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../../utils/formatters.dart';
import '../../widgets/destination_card.dart';
import '../../widgets/destination_network_image.dart';
import '../../widgets/empty_state_view.dart';
import '../../widgets/rating_badge.dart';
import '../destination_detail/destination_detail_screen.dart';

/// Home tab displaying branding, greeting, promo banner, categories, and recommendations.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.controller,
    required this.onSwitchTab,
  });

  final AppController controller;
  final ValueChanged<int> onSwitchTab;

  void _openDetail(BuildContext context, Destination destination) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DestinationDetailScreen(
          destination: destination,
          controller: controller,
          onSwitchTab: onSwitchTab,
        ),
      ),
    );
  }

  (Color bg, Color fg) _categoryTint(String id) {
    switch (id) {
      case 'alam':
        return (AppColors.primaryContainer, AppColors.brandBlue);
      case 'pantai':
        return (AppColors.secondaryContainer, AppColors.onSecondaryContainer);
      case 'pegunungan':
        return (AppColors.primaryContainer, AppColors.primary);
      case 'sejarah':
        return (AppColors.warningContainer, AppColors.onWarningContainer);
      case 'budaya':
        return (AppColors.secondaryContainer, AppColors.onSecondaryContainer);
      case 'hiburan':
        return (AppColors.successContainer, AppColors.onSuccessContainer);
      default:
        return (AppColors.primaryContainer, AppColors.brandBlue);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final firstName = controller.profile.name.trim().split(' ').first;
        final destinations = controller.destinations;
        final popular = controller.popularDestinations;
        final recommendations = destinations.take(4).toList();
        final promoDestination = destinations.cast<Destination?>().firstWhere(
              (d) => d?.id == 'raja_ampat',
              orElse: () => destinations.isNotEmpty ? destinations.first : null,
            );

        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HomeHeader(
                  firstName: firstName.isEmpty ? 'Traveler' : firstName,
                  onSearchTap: () => onSwitchTab(1),
                  onNotificationTap: () {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        const SnackBar(
                          content: Text('Promo baru: Diskon 25% Paket Raja Ampat!'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                  },
                ),
                if (controller.isLoading && destinations.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 48),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (controller.errorMessage != null && destinations.isEmpty)
                  EmptyStateView(
                    icon: Icons.cloud_off_rounded,
                    title: 'Gagal Memuat Data',
                    subtitle: controller.errorMessage!,
                    actionLabel: 'Coba Lagi',
                    onAction: controller.loadInitialData,
                  )
                else ...[
                  if (promoDestination != null) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                      ),
                      child: _PromoBanner(
                        imageUrl: promoDestination.imageUrl,
                        onTap: () {
                          controller.selectCategory(promoDestination.category);
                          onSwitchTab(1);
                        },
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                  ],
                  _SectionHeader(
                    title: 'Kategori Populer',
                    actionLabel: 'Lihat Semua',
                    onAction: () {
                      controller.selectCategory(null);
                      onSwitchTab(1);
                    },
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.categories.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 1.05,
                      ),
                      itemBuilder: (context, index) {
                        final Category category = controller.categories[index];
                        final (bg, fg) = _categoryTint(category.id);
                        return _CategoryGridItem(
                          category: category,
                          iconBackground: bg,
                          iconColor: fg,
                          onTap: () {
                            controller.selectCategory(category.name);
                            onSwitchTab(1);
                          },
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  _SectionHeader(
                    title: 'Destinasi Populer',
                    actionLabel: 'Lihat Semua',
                    onAction: () {
                      controller.selectCategory(null);
                      onSwitchTab(1);
                    },
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  SizedBox(
                    height: 276,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                      ),
                      scrollDirection: Axis.horizontal,
                      itemCount: popular.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final dest = popular[index];
                        return DestinationCard(
                          width: 240,
                          destination: dest,
                          isWishlisted: controller.isWishlisted(dest.id),
                          onTap: () => _openDetail(context, dest),
                          onWishlistToggle: () =>
                              controller.toggleWishlist(dest.id),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  _SectionHeader(
                    title: 'Rekomendasi Untukmu',
                    actionLabel: 'Jelajahi',
                    onAction: () => onSwitchTab(1),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: Column(
                      children: [
                        for (var i = 0; i < recommendations.length; i++) ...[
                          _RecommendationCard(
                            destination: recommendations[i],
                            isWishlisted:
                                controller.isWishlisted(recommendations[i].id),
                            onTap: () => _openDetail(context, recommendations[i]),
                            onWishlistToggle: () =>
                                controller.toggleWishlist(recommendations[i].id),
                          ),
                          if (i < recommendations.length - 1)
                            const SizedBox(height: 12),
                        ],
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({
    required this.firstName,
    required this.onSearchTap,
    required this.onNotificationTap,
  });

  final String firstName;
  final VoidCallback onSearchTap;
  final VoidCallback onNotificationTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: AppColors.brandBlue,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: const Icon(
                  Icons.travel_explore_rounded,
                  color: AppColors.onPrimary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('MyTrip', style: AppTextStyles.titleLg),
                    Text(
                      'Explore More, Travel Better.',
                      style: AppTextStyles.bodySm,
                    ),
                  ],
                ),
              ),
              Material(
                color: AppColors.surface,
                shape: const CircleBorder(
                  side: BorderSide(color: AppColors.outlineVariant),
                ),
                child: InkWell(
                  onTap: onNotificationTap,
                  customBorder: const CircleBorder(),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        const Icon(
                          Icons.notifications_none_rounded,
                          color: AppColors.onSurface,
                          size: 22,
                        ),
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.secondary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Halo, $firstName!',
            style: AppTextStyles.bodyMd.copyWith(color: AppColors.mutedText),
          ),
          const SizedBox(height: 2),
          Text(
            'Siap jelajahi Indonesia hari ini?',
            style: AppTextStyles.headlineMd,
          ),
          const SizedBox(height: AppSpacing.md),
          Material(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.full),
            child: InkWell(
              onTap: onSearchTap,
              borderRadius: BorderRadius.circular(AppRadius.full),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.full),
                  border: Border.all(color: AppColors.outline),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.search_rounded,
                      color: AppColors.brandBlue,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Mau liburan ke mana?',
                        style: AppTextStyles.bodyMd.copyWith(
                          color: AppColors.secondaryText,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: AppColors.primaryContainer,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.tune_rounded,
                        color: AppColors.primary,
                        size: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PromoBanner extends StatelessWidget {
  const _PromoBanner({
    required this.imageUrl,
    required this.onTap,
  });

  final String imageUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: Material(
        color: AppColors.onBackground,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 176,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                DestinationNetworkImage(
                  imageUrl: imageUrl,
                  height: 176,
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.onBackground.withValues(alpha: 0.25),
                        AppColors.onBackground.withValues(alpha: 0.85),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.secondary,
                          borderRadius: BorderRadius.circular(AppRadius.full),
                        ),
                        child: Text(
                          'Promo Liburan',
                          style: AppTextStyles.labelSm.copyWith(
                            color: AppColors.onSecondary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Diskon 25% Paket Raja Ampat',
                            style: AppTextStyles.titleLg.copyWith(
                              color: AppColors.onPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Pesan tiket wisata alam favoritmu sekarang.',
                            style: AppTextStyles.bodySm.copyWith(
                              color: AppColors.onPrimary.withValues(alpha: 0.9),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppTextStyles.titleMd),
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              actionLabel,
              style: AppTextStyles.labelMd.copyWith(
                color: AppColors.brandBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryGridItem extends StatelessWidget {
  const _CategoryGridItem({
    required this.category,
    required this.iconBackground,
    required this.iconColor,
    required this.onTap,
  });

  final Category category;
  final Color iconBackground;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  category.iconData,
                  color: iconColor,
                  size: 22,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                category.name,
                style: AppTextStyles.labelMd.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  const _RecommendationCard({
    required this.destination,
    required this.isWishlisted,
    required this.onTap,
    required this.onWishlistToggle,
  });

  final Destination destination;
  final bool isWishlisted;
  final VoidCallback onTap;
  final VoidCallback onWishlistToggle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              DestinationNetworkImage(
                imageUrl: destination.imageUrl,
                width: 96,
                height: 96,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.secondaryContainer,
                            borderRadius: BorderRadius.circular(AppRadius.full),
                          ),
                          child: Text(
                            destination.category,
                            style: AppTextStyles.labelSm.copyWith(
                              color: AppColors.onSecondaryContainer,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        RatingBadge(
                          rating: destination.rating,
                          backgroundColor: AppColors.surfaceContainerLow,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      destination.name,
                      style: AppTextStyles.titleSm,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      destination.location,
                      style: AppTextStyles.bodySm,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Mulai ${formatRupiah(destination.price)}',
                          style: AppTextStyles.labelLg.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                        InkWell(
                          onTap: onWishlistToggle,
                          borderRadius: BorderRadius.circular(AppRadius.full),
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: Icon(
                              isWishlisted
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              size: 20,
                              color: isWishlisted
                                  ? AppColors.error
                                  : AppColors.secondaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
