import 'package:flutter/material.dart';

import '../../controllers/app_controller.dart';
import '../../models/destination.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../../utils/formatters.dart';
import '../booking/booking_success_screen.dart';

class _PaymentOption {
  const _PaymentOption({
    required this.method,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    this.badge,
  });

  final String method;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String? badge;
}

/// Payment method selection screen between Booking and BookingSuccess.
class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({
    super.key,
    required this.destination,
    required this.visitDate,
    required this.visitorQuantity,
    required this.controller,
    required this.onSwitchTab,
  });

  final Destination destination;
  final DateTime visitDate;
  final int visitorQuantity;
  final AppController controller;
  final ValueChanged<int> onSwitchTab;

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  String _selectedMethod = 'QRIS';
  bool _isSubmitting = false;

  static const List<_PaymentOption> _ewalletOptions = [
    _PaymentOption(
      method: 'QRIS',
      title: 'QRIS',
      subtitle: 'Scan dari semua aplikasi e-wallet & bank',
      icon: Icons.qr_code_2_rounded,
      iconBackground: AppColors.primaryContainer,
      iconColor: AppColors.primary,
      badge: 'Instan',
    ),
    _PaymentOption(
      method: 'GoPay',
      title: 'GoPay',
      subtitle: 'Hubungkan akun GoPay untuk bayar cepat',
      icon: Icons.account_balance_wallet_outlined,
      iconBackground: AppColors.secondaryContainer,
      iconColor: AppColors.onSecondaryContainer,
    ),
    _PaymentOption(
      method: 'OVO',
      title: 'OVO',
      subtitle: 'Konfirmasi langsung via notifikasi OVO',
      icon: Icons.account_balance_wallet_outlined,
      iconBackground: AppColors.primaryContainer,
      iconColor: AppColors.primary,
    ),
  ];

  static const List<_PaymentOption> _virtualAccountOptions = [
    _PaymentOption(
      method: 'BCA Virtual Account',
      title: 'BCA Virtual Account',
      subtitle: 'Verifikasi otomatis tanpa bukti transfer',
      icon: Icons.account_balance_outlined,
      iconBackground: AppColors.surfaceContainer,
      iconColor: AppColors.primary,
    ),
    _PaymentOption(
      method: 'Mandiri Virtual Account',
      title: 'Mandiri Virtual Account',
      subtitle: "Bayar lewat Livin' by Mandiri atau ATM",
      icon: Icons.account_balance_outlined,
      iconBackground: AppColors.surfaceContainer,
      iconColor: AppColors.primary,
    ),
    _PaymentOption(
      method: 'BRI Virtual Account',
      title: 'BRI Virtual Account',
      subtitle: 'Bayar lewat BRImo atau ATM BRI',
      icon: Icons.account_balance_outlined,
      iconBackground: AppColors.surfaceContainer,
      iconColor: AppColors.primary,
    ),
  ];

  static const List<_PaymentOption> _cardOptions = [
    _PaymentOption(
      method: 'Kartu Kredit / Debit',
      title: 'Visa / Mastercard',
      subtitle: 'Simulasi pembayaran kartu aman',
      icon: Icons.credit_card_rounded,
      iconBackground: AppColors.surfaceContainer,
      iconColor: AppColors.primary,
    ),
  ];

  int get _totalPrice => widget.destination.price * widget.visitorQuantity;

  void _payNow() {
    if (_isSubmitting) return;
    setState(() => _isSubmitting = true);

    try {
      final booking = widget.controller.createBooking(
        destination: widget.destination,
        visitDate: widget.visitDate,
        visitorQuantity: widget.visitorQuantity,
      );

      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (successContext) => BookingSuccessScreen(
            booking: booking,
            paymentMethod: _selectedMethod,
            onGoToMyTrip: () {
              Navigator.of(successContext).popUntil((route) => route.isFirst);
              widget.onSwitchTab(3);
            },
            onGoToHome: () {
              Navigator.of(successContext).popUntil((route) => route.isFirst);
              widget.onSwitchTab(0);
            },
          ),
        ),
      );
    } on ArgumentError catch (e) {
      setState(() => _isSubmitting = false);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              e.message?.toString() ?? 'Data booking tidak valid.',
            ),
          ),
        );
    }
  }

  Widget _buildSection(String title, List<_PaymentOption> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.titleMd),
        const SizedBox(height: 10),
        for (var i = 0; i < options.length; i++) ...[
          _PaymentMethodCard(
            option: options[i],
            isSelected: _selectedMethod == options[i].method,
            onTap: () => setState(() => _selectedMethod = options[i].method),
          ),
          if (i < options.length - 1) const SizedBox(height: 10),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Metode Pembayaran'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: const Icon(
                          Icons.confirmation_number_outlined,
                          color: AppColors.primary,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.destination.name,
                              style: AppTextStyles.titleSm,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${formatShortDate(widget.visitDate)} • ${widget.visitorQuantity} Pengunjung',
                              style: AppTextStyles.bodySm,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        formatRupiah(_totalPrice),
                        style: AppTextStyles.titleMd.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              _buildSection('E-Wallet & QRIS', _ewalletOptions),
              const SizedBox(height: AppSpacing.lg),
              _buildSection('Virtual Account', _virtualAccountOptions),
              const SizedBox(height: AppSpacing.lg),
              _buildSection('Kartu Kredit / Debit', _cardOptions),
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
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: 12,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Metode: $_selectedMethod',
                        style: AppTextStyles.labelSm,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        formatRupiah(_totalPrice),
                        style: AppTextStyles.titleLg.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _isSubmitting ? null : _payNow,
                  child: Text(
                    _isSubmitting ? 'Memproses...' : 'Bayar Sekarang',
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

class _PaymentMethodCard extends StatelessWidget {
  const _PaymentMethodCard({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  final _PaymentOption option;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.outlineVariant,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: option.iconBackground,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(option.icon, color: option.iconColor, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            option.title,
                            style: AppTextStyles.titleSm,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (option.badge != null) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.successContainer,
                              borderRadius: BorderRadius.circular(AppRadius.full),
                            ),
                            child: Text(
                              option.badge!,
                              style: AppTextStyles.labelSm.copyWith(
                                color: AppColors.onSuccessContainer,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      option.subtitle,
                      style: AppTextStyles.bodySm,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.outline,
                    width: 2,
                  ),
                ),
                alignment: Alignment.center,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected ? AppColors.primary : Colors.transparent,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
