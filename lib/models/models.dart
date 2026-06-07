// ─── User Model ───────────────────────────────────────────────────────────────
class UserModel {
  final String uid;
  final String name;
  final String email;
  final String phone;
  final String role; // 'rider' or 'driver'
  final String studentId;
  final String university;
  final double rating;
  final int totalRides;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.studentId,
    required this.university,
    this.rating = 5.0,
    this.totalRides = 0,
  });

  bool get isDriver => role == 'driver';
  bool get isRider  => role == 'rider';
}

// ─── Ride Model ───────────────────────────────────────────────────────────────
class RideModel {
  final String rideId;
  final String driverId;
  final String driverName;
  final double driverRating;
  final String carModel;
  final String plateNo;
  final String fromLocation;
  final String toLocation;
  final String departureTime;
  final String departureDate;
  final int totalSeats;
  final int availableSeats;
  final double pricePerSeat;
  final String status; // 'open', 'full', 'completed'

  RideModel({
    required this.rideId,
    required this.driverId,
    required this.driverName,
    this.driverRating = 4.8,
    required this.carModel,
    required this.plateNo,
    required this.fromLocation,
    required this.toLocation,
    required this.departureTime,
    required this.departureDate,
    required this.totalSeats,
    required this.availableSeats,
    required this.pricePerSeat,
    this.status = 'open',
  });

  bool get isFull => availableSeats == 0;
}

// ─── Booking Model ─────────────────────────────────────────────────────────────
class BookingModel {
  final String bookingId;
  final String rideId;
  final String riderId;
  final String riderName;
  final String driverName;
  final String carModel;
  final String plateNo;
  final String fromLocation;
  final String toLocation;
  final String departureTime;
  final String departureDate;
  final int seatsBooked;
  final double totalFare;
  final String paymentStatus;  // 'pending', 'paid'
  final String boardingStatus; // 'booked', 'boarded', 'alighted'

  BookingModel({
    required this.bookingId,
    required this.rideId,
    required this.riderId,
    required this.riderName,
    required this.driverName,
    required this.carModel,
    required this.plateNo,
    required this.fromLocation,
    required this.toLocation,
    required this.departureTime,
    required this.departureDate,
    required this.seatsBooked,
    required this.totalFare,
    this.paymentStatus = 'pending',
    this.boardingStatus = 'booked',
  });

  bool get isPaid      => paymentStatus == 'paid';
  bool get isBoarded   => boardingStatus == 'boarded';
  bool get isCompleted => boardingStatus == 'alighted';
}

// ─── Dummy Data ───────────────────────────────────────────────────────────────
class DummyData {
  static final List<RideModel> rides = [
    RideModel(
      rideId: 'r1',
      driverId: 'd1',
      driverName: 'Ahmad Zulkifli',
      driverRating: 4.9,
      carModel: 'Perodua Myvi',
      plateNo: 'WQK 1234',
      fromLocation: 'Cheras, Kuala Lumpur',
      toLocation: 'UniKL MIIT, KL',
      departureTime: '07:30 AM',
      departureDate: 'Mon, 09 Jun 2025',
      totalSeats: 3,
      availableSeats: 2,
      pricePerSeat: 5.00,
    ),
    RideModel(
      rideId: 'r2',
      driverId: 'd2',
      driverName: 'Nurul Izzati',
      driverRating: 4.7,
      carModel: 'Honda City',
      plateNo: 'VBB 5678',
      fromLocation: 'Ampang, Selangor',
      toLocation: 'UniKL MIIT, KL',
      departureTime: '08:00 AM',
      departureDate: 'Mon, 09 Jun 2025',
      totalSeats: 4,
      availableSeats: 3,
      pricePerSeat: 6.00,
    ),
    RideModel(
      rideId: 'r3',
      driverId: 'd3',
      driverName: 'Haziq Ramli',
      driverRating: 4.5,
      carModel: 'Proton Saga',
      plateNo: 'WXP 9012',
      fromLocation: 'Puchong, Selangor',
      toLocation: 'UniKL MIIT, KL',
      departureTime: '07:00 AM',
      departureDate: 'Mon, 09 Jun 2025',
      totalSeats: 3,
      availableSeats: 1,
      pricePerSeat: 7.00,
    ),
    RideModel(
      rideId: 'r4',
      driverId: 'd4',
      driverName: 'Siti Hajar',
      driverRating: 5.0,
      carModel: 'Toyota Vios',
      plateNo: 'WTF 3456',
      fromLocation: 'Kajang, Selangor',
      toLocation: 'UniKL MIIT, KL',
      departureTime: '08:30 AM',
      departureDate: 'Mon, 09 Jun 2025',
      totalSeats: 4,
      availableSeats: 4,
      pricePerSeat: 8.00,
    ),
  ];

  static final List<BookingModel> bookings = [
    BookingModel(
      bookingId: 'b1',
      rideId: 'r1',
      riderId: 'u1',
      riderName: 'Fadz',
      driverName: 'Ahmad Zulkifli',
      carModel: 'Perodua Myvi',
      plateNo: 'WQK 1234',
      fromLocation: 'Cheras, Kuala Lumpur',
      toLocation: 'UniKL MIIT, KL',
      departureTime: '07:30 AM',
      departureDate: 'Mon, 09 Jun 2025',
      seatsBooked: 1,
      totalFare: 5.00,
      paymentStatus: 'paid',
      boardingStatus: 'alighted',
    ),
    BookingModel(
      bookingId: 'b2',
      rideId: 'r2',
      riderId: 'u1',
      riderName: 'Fadz',
      driverName: 'Nurul Izzati',
      carModel: 'Honda City',
      plateNo: 'VBB 5678',
      fromLocation: 'Ampang, Selangor',
      toLocation: 'UniKL MIIT, KL',
      departureTime: '08:00 AM',
      departureDate: 'Mon, 09 Jun 2025',
      seatsBooked: 1,
      totalFare: 6.00,
      paymentStatus: 'pending',
      boardingStatus: 'booked',
    ),
  ];
}