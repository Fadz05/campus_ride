import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  bool _paid = false;
  bool _isLoading = false;

  Future<void> _confirmPayment() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() { _isLoading = false; _paid = true; });
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final driverName = args['driverName'] as String;
    final from       = args['from'] as String;
    final to         = args['to'] as String;
    final totalFare  = args['totalFare'] as double;
    final seats      = args['seats'] as int;
    final carModel   = args['carModel'] as String;
    final plateNo    = args['plateNo'] as String;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Payment'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: _paid ? _SuccessView(
          driverName: driverName,
          from: from,
          to: to,
          totalFare: totalFare,
        ) : _PaymentView(
          driverName: driverName,
          from: from,
          to: to,
          totalFare: totalFare,
          seats: seats,
          carModel: carModel,
          plateNo: plateNo,
          isLoading: _isLoading,
          onPaid: _confirmPayment,
        ),
      ),
    );
  }
}

// ─── Payment View ─────────────────────────────────────────────────────────────
class _PaymentView extends StatelessWidget {
  final String driverName, from, to, carModel, plateNo;
  final double totalFare;
  final int seats;
  final bool isLoading;
  final VoidCallback onPaid;

  const _PaymentView({
    required this.driverName, required this.from, required this.to,
    required this.totalFare, required this.seats,
    required this.carModel, required this.plateNo,
    required this.isLoading, required this.onPaid,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // Summary card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: AppTheme.surface, borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05),
                  blurRadius: 10, offset: const Offset(0, 4))]),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Booking Summary',
                  style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 12),
              _SummaryRow(label: 'Driver', value: driverName),
              _SummaryRow(label: 'Car', value: '$carModel • $plateNo'),
              _SummaryRow(label: 'From', value: from),
              _SummaryRow(label: 'To', value: to),
              _SummaryRow(label: 'Seats', value: '$seats seat(s)'),
              const Divider(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total Amount',
                      style: Theme.of(context).textTheme.bodyLarge
                          ?.copyWith(fontWeight: FontWeight.w600)),
                  Text('RM ${totalFare.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(color: AppTheme.primary)),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        Text('Scan to Pay', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 6),
        Text('Scan the CIMB QR code below with any banking app',
            style: Theme.of(context).textTheme.bodyMedium),

        const SizedBox(height: 16),

        // QR Code placeholder
        Center(
          child: Container(
            width: 240, height: 240,
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08),
                  blurRadius: 16, offset: const Offset(0, 4))],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // TODO: Replace this with Image.asset('assets/images/cimb_qr.png')
                // when you have the QR image
                Container(
                  width: 180, height: 180,
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceVariant,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.divider),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.qr_code_rounded,
                          size: 80, color: AppTheme.textSecondary),
                      const SizedBox(height: 8),
                      Text('CIMB QR Code',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(fontWeight: FontWeight.w600)),
                      Text('Paste your QR image here',
                          style: Theme.of(context).textTheme.bodySmall,
                          textAlign: TextAlign.center),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // CIMB branding
        Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                    color: const Color(0xFFCC0001),
                    borderRadius: BorderRadius.circular(6)),
                child: const Text('CIMB',
                    style: TextStyle(color: Colors.white,
                        fontWeight: FontWeight.w700, fontSize: 13)),
              ),
              const SizedBox(width: 8),
              Text('DuitNow QR',
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w500)),
            ],
          ),
        ),

        const SizedBox(height: 28),

        // Steps
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
              color: AppTheme.primaryLight,
              borderRadius: BorderRadius.circular(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('How to pay:',
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: AppTheme.primary, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              _Step(number: '1', text: 'Open your bank app (CIMB Clicks, Maybank2u, etc.)'),
              _Step(number: '2', text: 'Tap "Scan QR" or "DuitNow QR"'),
              _Step(number: '3', text: 'Scan the QR code above'),
              _Step(number: '4', text: 'Enter RM ${totalFare.toStringAsFixed(2)} and confirm'),
              _Step(number: '5', text: 'Come back and tap "I\'ve Paid" below'),
            ],
          ),
        ),

        const SizedBox(height: 24),

        PrimaryButton(
          label: "I've Paid — Confirm Booking",
          isLoading: isLoading,
          icon: Icons.check_circle_outline_rounded,
          onPressed: onPaid,
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

// ─── Success View ─────────────────────────────────────────────────────────────
class _SuccessView extends StatelessWidget {
  final String driverName, from, to;
  final double totalFare;

  const _SuccessView({
    required this.driverName, required this.from,
    required this.to, required this.totalFare,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 40),
        Center(
          child: Container(
            width: 100, height: 100,
            decoration: const BoxDecoration(
                color: AppTheme.primaryLight, shape: BoxShape.circle),
            child: const Icon(Icons.check_circle_rounded,
                color: AppTheme.primary, size: 60),
          ),
        ),
        const SizedBox(height: 24),
        Text('Booking Confirmed!',
            style: Theme.of(context).textTheme.displayMedium,
            textAlign: TextAlign.center),
        const SizedBox(height: 8),
        Text('Your ride has been booked successfully.',
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center),
        const SizedBox(height: 32),

        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: AppTheme.surface, borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05),
                  blurRadius: 10, offset: const Offset(0, 4))]),
          child: Column(
            children: [
              _SummaryRow(label: 'Driver', value: driverName),
              _SummaryRow(label: 'From', value: from),
              _SummaryRow(label: 'To', value: to),
              const Divider(height: 20),
              _SummaryRow(
                  label: 'Amount Paid',
                  value: 'RM ${totalFare.toStringAsFixed(2)}'),
              _SummaryRow(label: 'Status', value: '✅ Paid'),
            ],
          ),
        ),

        const SizedBox(height: 28),
        PrimaryButton(
          label: 'Back to Home',
          icon: Icons.home_rounded,
          onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context, '/rider/home', (r) => false),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

// ─── Helpers ──────────────────────────────────────────────────────────────────
class _SummaryRow extends StatelessWidget {
  final String label, value;
  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          Flexible(
            child: Text(value,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w500),
                textAlign: TextAlign.right),
          ),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  final String number, text;
  const _Step({required this.number, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 18, height: 18,
            decoration: const BoxDecoration(
                color: AppTheme.primary, shape: BoxShape.circle),
            child: Center(
              child: Text(number,
                  style: const TextStyle(color: Colors.white,
                      fontSize: 10, fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: AppTheme.primary)),
          ),
        ],
      ),
    );
  }
}