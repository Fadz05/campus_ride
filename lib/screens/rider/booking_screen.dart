import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';
import '../../widgets/common_widgets.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  int _seats = 1;
  bool _isLoading = false;

  Future<void> _confirmBooking(RideModel ride) async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() => _isLoading = false);

    Navigator.pushNamed(
      context,
      '/rider/payment',
      arguments: {
        'driverName': ride.driverName,
        'from': ride.fromLocation,
        'to': ride.toLocation,
        'time': ride.departureTime,
        'totalFare': ride.pricePerSeat * _seats,
        'seats': _seats,
        'carModel': ride.carModel,
        'plateNo': ride.plateNo,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final ride = ModalRoute.of(context)!.settings.arguments as RideModel;
    final total = ride.pricePerSeat * _seats;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Booking Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Driver card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05),
                      blurRadius: 10, offset: const Offset(0, 4))
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: AppTheme.primaryLight,
                    child: Text(ride.driverName[0].toUpperCase(),
                        style: const TextStyle(color: AppTheme.primary,
                            fontSize: 22, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(ride.driverName,
                            style: Theme.of(context).textTheme.headlineSmall),
                        Row(
                          children: [
                            const Icon(Icons.star_rounded,
                                color: Color(0xFFFBBF24), size: 14),
                            const SizedBox(width: 3),
                            Text(ride.driverRating.toStringAsFixed(1),
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(fontWeight: FontWeight.w600)),
                            const SizedBox(width: 6),
                            Text('• ${ride.carModel}',
                                style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                        color: AppTheme.surfaceVariant,
                        borderRadius: BorderRadius.circular(6)),
                    child: Text(ride.plateNo,
                        style: const TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Route
            Text('Route', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  _RouteRow(
                      icon: Icons.radio_button_checked_rounded,
                      iconColor: AppTheme.primary,
                      label: 'Pick Up',
                      value: ride.fromLocation),
                  Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Column(
                      children: List.generate(3, (_) => Container(
                        width: 2, height: 6,
                        margin: const EdgeInsets.symmetric(vertical: 2),
                        color: AppTheme.divider,
                      )),
                    ),
                  ),
                  _RouteRow(
                      icon: Icons.location_on_rounded,
                      iconColor: AppTheme.error,
                      label: 'Drop Off',
                      value: ride.toLocation),
                  const Divider(height: 20),
                  Row(
                    children: [
                      _DetailChip(icon: Icons.access_time_rounded, label: ride.departureTime),
                      const SizedBox(width: 8),
                      _DetailChip(icon: Icons.calendar_today_rounded, label: ride.departureDate),
                      const SizedBox(width: 8),
                      _DetailChip(icon: Icons.event_seat_rounded,
                          label: '${ride.availableSeats} left'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Seat selector
            Text('Select Seats', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(16)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Number of seats',
                      style: Theme.of(context).textTheme.bodyLarge),
                  Row(
                    children: [
                      _SeatBtn(
                          icon: Icons.remove_rounded,
                          onTap: _seats > 1
                              ? () => setState(() => _seats--)
                              : null),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text('$_seats',
                            style: Theme.of(context).textTheme.headlineMedium
                                ?.copyWith(color: AppTheme.primary)),
                      ),
                      _SeatBtn(
                          icon: Icons.add_rounded,
                          onTap: _seats < ride.availableSeats
                              ? () => setState(() => _seats++)
                              : null),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Fare summary
            Text('Fare Summary', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  _FareRow(label: 'Price per seat',
                      value: 'RM ${ride.pricePerSeat.toStringAsFixed(2)}'),
                  const SizedBox(height: 8),
                  _FareRow(label: 'Seats', value: '$_seats seat(s)'),
                  const Divider(height: 20),
                  _FareRow(
                      label: 'Total Fare',
                      value: 'RM ${total.toStringAsFixed(2)}',
                      isTotal: true),
                ],
              ),
            ),

            const SizedBox(height: 28),

            PrimaryButton(
              label: 'Confirm & Proceed to Payment',
              isLoading: _isLoading,
              icon: Icons.payment_rounded,
              onPressed: () => _confirmBooking(ride),
            ),
            const SizedBox(height: 10),
            Center(
              child: Text(
                'You will scan the CIMB QR code on the next screen',
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _RouteRow extends StatelessWidget {
  final IconData icon; final Color iconColor;
  final String label; final String value;
  const _RouteRow({required this.icon, required this.iconColor,
    required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 20),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: AppTheme.textHint)),
          Text(value, style: Theme.of(context).textTheme.bodyLarge
              ?.copyWith(fontWeight: FontWeight.w500)),
        ]),
      ],
    );
  }
}

class _DetailChip extends StatelessWidget {
  final IconData icon; final String label;
  const _DetailChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
            color: AppTheme.surfaceVariant,
            borderRadius: BorderRadius.circular(8)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 12, color: AppTheme.primary),
            const SizedBox(width: 4),
            Flexible(child: Text(label,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(fontWeight: FontWeight.w500),
                overflow: TextOverflow.ellipsis)),
          ],
        ),
      ),
    );
  }
}

class _FareRow extends StatelessWidget {
  final String label; final String value; final bool isTotal;
  const _FareRow({required this.label, required this.value, this.isTotal = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: isTotal
            ? Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)
            : Theme.of(context).textTheme.bodyMedium),
        Text(value, style: isTotal
            ? Theme.of(context).textTheme.headlineSmall?.copyWith(color: AppTheme.primary)
            : Theme.of(context).textTheme.bodyMedium
                ?.copyWith(fontWeight: FontWeight.w500, color: AppTheme.textPrimary)),
      ],
    );
  }
}

class _SeatBtn extends StatelessWidget {
  final IconData icon; final VoidCallback? onTap;
  const _SeatBtn({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36, height: 36,
        decoration: BoxDecoration(
            color: onTap != null ? AppTheme.primaryLight : AppTheme.surfaceVariant,
            borderRadius: BorderRadius.circular(10)),
        child: Icon(icon,
            color: onTap != null ? AppTheme.primary : AppTheme.textHint,
            size: 20),
      ),
    );
  }
}