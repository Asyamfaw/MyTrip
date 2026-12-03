import 'package:flutter/material.dart';

import '../../controllers/app_controller.dart';
import '../../models/booking.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../../utils/formatters.dart';
import '../../widgets/destination_network_image.dart';
import '../../widgets/empty_state_view.dart';
import '../../widgets/status_badge.dart';

/// My Trip tab displaying booking history filtered by status and cancellation actions.
class MyTripScreen extends StatefulWidget {
  const MyTripScreen({
    super.key,
    required this.controller,
    required this.onSwitchTab,
  });

  final AppController controller;
  final ValueChanged<int> onSwitchTab;

  @override
  State<MyTripScreen> createState() => _MyTripScreenState();
}

class _MyTripScreenState extends State<MyTripScreen> {
  BookingStatus _selectedStatus = BookingStatus.upcoming;

  Future<void> _confirmCancel(Booking booking) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Batalkan Booking?'),
        content: Text(
          'Apakah kamu yakin ingin membatalkan booking ${booking.id} untuk ${booking.destinationName}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Tidak'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: AppColors.onError,
            ),
            child: const Text('Ya, Batalkan'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      widget.controller.cancelBooking(booking.id);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('Booking ${booking.id} berhasil dibatalkan.'),
            duration: const Duration(seconds: 2),
          ),
        );
    }
  }

  void _showBookingDetail(Booking booking) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(booking.id, style: AppTextStyles.monoMd),
                    StatusBadge(status: booking.status),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(booking.destinationName, style: AppTextStyles.titleLg),
                const SizedBox(height: 4),
                Text(booking.destinationLocation, style: AppTextStyles.bodySm),
                const SizedBox(height: AppSpacing.md),
                const Divider(color: AppColors.outlineVariant),
                const SizedBox(height: AppSpacing.sm),
                _DetailRow(
                  label: 'Tanggal Kunjungan',
                  value: formatShortDate(booking.visitDate),
                ),
                _DetailRow(
                  label: 'Jumlah Pengunjung',
                  value: '${booking.visitorQuantity} Pengunjung',
                ),
                _DetailRow(
                  label: 'Harga per Pengunjung',
                  value: formatRupiah(booking.pricePerVisitor),
                ),
                _DetailRow(
                  label: 'Total Pembayaran',
                  value: formatRupiah(booking.totalPrice),
                  highlight: true,
                ),
                const SizedBox(height: AppSpacing.md),
                if (booking.status == BookingStatus.upcoming) ...[
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.of(sheetContext).pop();
                            _confirmCancel(booking);
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.error,
                            side: const BorderSide(color: AppColors.error),
                          ),
                          child: const Text('Batalkan'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(sheetContext).pop();
                            widget.controller.completeBooking(booking.id);
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Booking ${booking.id} ditandai selesai.',
                                  ),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.success,
                            foregroundColor: AppColors.onPrimary,
                          ),
                          child: const Text('Tandai Selesai'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                ],
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(sheetContext).pop(),
                    child: const Text('Tutup'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final bookings = widget.controller.bookingsByStatus(_selectedStatus);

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
                    Text('My Trip', style: AppTextStyles.headlineLg),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainer,
                        borderRadius: BorderRadius.circular(AppRadius.full),
                      ),
                      child: Row(
                        children: [
                          for (final status in BookingStatus.values)
                            Expanded(
                              child: _StatusSegmentButton(
                                label: status.label,
                                isSelected: _selectedStatus == status,
                                onTap: () {
                                  setState(() => _selectedStatus = status);
                                },
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: bookings.isEmpty
                    ? EmptyStateView(
                        icon: Icons.luggage_outlined,
                        title: 'Belum Ada Perjalanan ${_selectedStatus.label}',
                        subtitle:
                            'Pesan tiket destinasi wisata pilihanmu dan kelola jadwal perjalanan di sini.',
                        actionLabel: 'Jelajahi Destinasi',
                        onAction: () => widget.onSwitchTab(1),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          AppSpacing.sm,
                          AppSpacing.md,
                          AppSpacing.lg,
                        ),
                        itemCount: bookings.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final booking = bookings[index];
                          return _BookingCard(
                            booking: booking,
                            onShowDetail: () => _showBookingDetail(booking),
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

class _StatusSegmentButton extends StatelessWidget {
  const _StatusSegmentButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.surface : Colors.transparent,
      borderRadius: BorderRadius.circular(AppRadius.full),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.full),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppTextStyles.labelMd.copyWith(
              color: isSelected ? AppColors.brandBlue : AppColors.mutedText,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  const _BookingCard({
    required this.booking,
    required this.onShowDetail,
  });

  final Booking booking;
  final VoidCallback onShowDetail;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  booking.id,
                  style: AppTextStyles.monoMd.copyWith(
                    color: AppColors.mutedText,
                  ),
                ),
                StatusBadge(status: booking.status),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                DestinationNetworkImage(
                  imageUrl: booking.destinationImageUrl,
                  width: 76,
                  height: 76,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        booking.destinationName,
                        style: AppTextStyles.titleMd,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_today_outlined,
                            size: 14,
                            color: AppColors.brandBlue,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            formatShortDate(booking.visitDate),
                            style: AppTextStyles.bodySm,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.group_outlined,
                            size: 14,
                            color: AppColors.brandBlue,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${booking.visitorQuantity} Pengunjung',
                            style: AppTextStyles.bodySm,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(color: AppColors.outlineVariant, height: 1),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Total Pembayaran', style: AppTextStyles.bodySm),
                      Text(
                        formatRupiah(booking.totalPrice),
                        style: AppTextStyles.titleMd.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton.tonal(
                  onPressed: onShowDetail,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primaryContainer,
                    foregroundColor: AppColors.onPrimaryContainer,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                  ),
                  child: const Text('Lihat Detail'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.bodySm),
          Text(
            value,
            style: highlight
                ? AppTextStyles.titleSm.copyWith(color: AppColors.primary)
                : AppTextStyles.titleSm,
          ),
        ],
      ),
    );
  }
}
