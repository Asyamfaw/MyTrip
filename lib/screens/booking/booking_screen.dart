import 'package:flutter/material.dart';

import '../../controllers/app_controller.dart';
import '../../models/destination.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../../utils/formatters.dart';
import '../../widgets/destination_network_image.dart';
import '../destination_detail/payment_method_screen.dart';

/// Booking form screen for selecting visit date, visitor quantity, and confirming booking.
class BookingScreen extends StatefulWidget {
  const BookingScreen({
    super.key,
    required this.destination,
    required this.controller,
    required this.onSwitchTab,
  });

  final Destination destination;
  final AppController controller;
  final ValueChanged<int> onSwitchTab;

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  late DateTime _selectedDate;
  int _visitorQuantity = 1;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedDate = DateTime(now.year, now.month, now.day).add(
      const Duration(days: 1),
    );
  }

  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  int get _totalPrice => widget.destination.price * _visitorQuantity;

  Future<void> _pickVisitDate() async {
    final today = _today;
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate.isBefore(today) ? today : _selectedDate,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
    );
    if (picked != null && mounted) {
      setState(() {
        _selectedDate = DateTime(picked.year, picked.month, picked.day);
      });
    }
  }

  void _decrementVisitors() {
    if (_visitorQuantity <= 1) return;
    setState(() => _visitorQuantity--);
  }

  void _incrementVisitors() {
    setState(() => _visitorQuantity++);
  }

  void _confirmBooking() {
    if (widget.destination.id.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('Destinasi tidak valid.')),
        );
      return;
    }

    final selectedDay = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
    );
    if (selectedDay.isBefore(_today) || _visitorQuantity < 1) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Periksa kembali tanggal kunjungan dan jumlah pengunjung.'),
          ),
        );
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PaymentMethodScreen(
          destination: widget.destination,
          visitDate: selectedDay,
          visitorQuantity: _visitorQuantity,
          controller: widget.controller,
          onSwitchTab: widget.onSwitchTab,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final destination = widget.destination;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Detail Pemesanan'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      DestinationNetworkImage(
                        imageUrl: destination.imageUrl,
                        width: 72,
                        height: 72,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              destination.name,
                              style: AppTextStyles.titleMd,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  size: 14,
                                  color: AppColors.brandBlue,
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    destination.location,
                                    style: AppTextStyles.bodySm,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: formatRupiah(destination.price),
                                    style: AppTextStyles.titleSm.copyWith(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  TextSpan(
                                    text: ' / pengunjung',
                                    style: AppTextStyles.bodySm,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Tanggal Kunjungan', style: AppTextStyles.titleSm),
                      const SizedBox(height: 10),
                      InkWell(
                        onTap: _pickVisitDate,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(AppRadius.md),
                            border: Border.all(color: AppColors.outline),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.calendar_month_outlined,
                                color: AppColors.brandBlue,
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  formatShortDate(_selectedDate),
                                  style: AppTextStyles.bodyMd.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const Icon(
                                Icons.edit_calendar_outlined,
                                color: AppColors.mutedText,
                                size: 18,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Jumlah Pengunjung',
                              style: AppTextStyles.titleSm,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${formatRupiah(destination.price)} per tiket',
                              style: AppTextStyles.bodySm,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      _StepperButton(
                        icon: Icons.remove_rounded,
                        enabled: _visitorQuantity > 1,
                        onTap: _decrementVisitors,
                      ),
                      SizedBox(
                        width: 36,
                        child: Text(
                          '$_visitorQuantity',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.titleMd,
                        ),
                      ),
                      _StepperButton(
                        icon: Icons.add_rounded,
                        enabled: true,
                        onTap: _incrementVisitors,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Ringkasan Pembayaran', style: AppTextStyles.titleSm),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Tiket Masuk (${_visitorQuantity}x)',
                            style: AppTextStyles.bodyMd.copyWith(
                              color: AppColors.mutedText,
                            ),
                          ),
                          Text(
                            formatRupiah(_totalPrice),
                            style: AppTextStyles.titleSm,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Biaya Layanan',
                            style: AppTextStyles.bodyMd.copyWith(
                              color: AppColors.mutedText,
                            ),
                          ),
                          Text(
                            'Gratis',
                            style: AppTextStyles.titleSm.copyWith(
                              color: AppColors.success,
                            ),
                          ),
                        ],
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Divider(
                          color: AppColors.outlineVariant,
                          height: 1,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Total Pembayaran', style: AppTextStyles.titleSm),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              formatRupiah(_totalPrice),
                              style: AppTextStyles.titleLg.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w700,
                              ),
                              textAlign: TextAlign.end,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.outlineVariant)),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _confirmBooking,
                child: const Text('Confirm Booking'),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: enabled ? AppColors.primaryContainer : AppColors.surfaceContainer,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: enabled ? onTap : null,
        customBorder: const CircleBorder(),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Icon(
            icon,
            size: 18,
            color: enabled ? AppColors.brandBlue : AppColors.secondaryText,
          ),
        ),
      ),
    );
  }
}
