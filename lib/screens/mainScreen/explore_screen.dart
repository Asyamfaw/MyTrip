import 'package:flutter/material.dart';

import '../../controllers/app_controller.dart';
import '../../models/destination.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/destination_card.dart';
import '../../widgets/empty_state_view.dart';
import '../destination_detail/destination_detail_screen.dart';

enum _ExploreSort {
  popular('Terpopuler'),
  lowestPrice('Termurah'),
  highestRating('Rating Tertinggi');

  const _ExploreSort(this.label);
  final String label;
}

/// Explore tab with real-time search, category filters, and sorting.
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    super.key,
    required this.controller,
    required this.onSwitchTab,
  });

  final AppController controller;
  final ValueChanged<int> onSwitchTab;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  late final TextEditingController _searchController;
  _ExploreSort _sortMode = _ExploreSort.popular;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: widget.controller.searchQuery,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Destination> _sortedDestinations(List<Destination> items) {
    final sorted = List<Destination>.from(items);
    switch (_sortMode) {
      case _ExploreSort.popular:
        sorted.sort((a, b) => b.reviewCount.compareTo(a.reviewCount));
      case _ExploreSort.lowestPrice:
        sorted.sort((a, b) => a.price.compareTo(b.price));
      case _ExploreSort.highestRating:
        sorted.sort((a, b) => b.rating.compareTo(a.rating));
    }
    return sorted;
  }

  void _cycleSort() {
    setState(() {
      final values = _ExploreSort.values;
      _sortMode = values[(_sortMode.index + 1) % values.length];
    });
  }

  void _openDetail(BuildContext context, Destination destination) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DestinationDetailScreen(
          destination: destination,
          controller: widget.controller,
          onSwitchTab: widget.onSwitchTab,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final filtered =
            _sortedDestinations(widget.controller.filteredDestinations);
        final selectedCategory = widget.controller.selectedCategory;

        return SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Explore', style: AppTextStyles.headlineLg),
                        Material(
                          color: AppColors.surfaceContainer,
                          borderRadius: BorderRadius.circular(AppRadius.full),
                          child: InkWell(
                            onTap: _cycleSort,
                            borderRadius: BorderRadius.circular(AppRadius.full),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.swap_vert_rounded,
                                    size: 16,
                                    color: AppColors.brandBlue,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    _sortMode.label,
                                    style: AppTextStyles.labelMd.copyWith(
                                      color: AppColors.onSurface,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _searchController,
                      onChanged: widget.controller.setSearchQuery,
                      decoration: InputDecoration(
                        hintText: 'Cari destinasi atau kota...',
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          color: AppColors.brandBlue,
                        ),
                        suffixIcon: widget.controller.searchQuery.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.close_rounded),
                                onPressed: () {
                                  _searchController.clear();
                                  widget.controller.setSearchQuery('');
                                },
                              )
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadius.full),
                          borderSide: const BorderSide(color: AppColors.outline),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadius.full),
                          borderSide: const BorderSide(color: AppColors.outline),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadius.full),
                          borderSide: const BorderSide(
                            color: AppColors.brandBlue,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 44,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  scrollDirection: Axis.horizontal,
                  itemCount: widget.controller.categories.length + 1,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return CategoryChip(
                        label: 'Semua',
                        isSelected: selectedCategory == null,
                        onTap: () => widget.controller.selectCategory(null),
                      );
                    }
                    final category = widget.controller.categories[index - 1];
                    return CategoryChip(
                      label: category.name,
                      icon: category.iconData,
                      isSelected: selectedCategory == category.name,
                      onTap: () =>
                          widget.controller.selectCategory(category.name),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  12,
                  AppSpacing.md,
                  8,
                ),
                child: Text(
                  'Menampilkan ${filtered.length} destinasi',
                  style: AppTextStyles.bodySm,
                ),
              ),
              Expanded(
                child: widget.controller.isLoading &&
                        widget.controller.destinations.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : filtered.isEmpty
                        ? EmptyStateView(
                            icon: Icons.search_off_rounded,
                            title: 'Destinasi Tidak Ditemukan',
                            subtitle:
                                'Coba ubah kata kunci pencarian atau pilih kategori lain.',
                            actionLabel: 'Reset Filter',
                            onAction: () {
                              _searchController.clear();
                              widget.controller.clearFilters();
                            },
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(
                              AppSpacing.md,
                              4,
                              AppSpacing.md,
                              AppSpacing.lg,
                            ),
                            itemCount: filtered.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final dest = filtered[index];
                              return DestinationCard(
                                destination: dest,
                                isWishlisted:
                                    widget.controller.isWishlisted(dest.id),
                                onTap: () => _openDetail(context, dest),
                                onWishlistToggle: () =>
                                    widget.controller.toggleWishlist(dest.id),
                              );
                            },
                          ),
              ),
            ],
          ),
        );
      },
    );
  }
}
