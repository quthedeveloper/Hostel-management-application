// Sample data for the UI screens (no backend yet).
// When Firebase comes, these lists are replaced by Firestore data.

class Hostel {
  final String name;
  final String location;
  final double price; // per month, GH₵
  final double rating;
  final int reviews;
  final String gender; // Female, Male, Mixed
  final String about;

  const Hostel({
    required this.name,
    required this.location,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.gender,
    required this.about,
  });
}

const sampleHostels = <Hostel>[
  Hostel(
    name: 'Sunrise Hostel',
    location: 'Accra, Ghana',
    price: 1200,
    rating: 4.8,
    reviews: 120,
    gender: 'Mixed',
    about:
        'A modern and secure hostel located near the university. '
        'Comfortable rooms, clean environment and great facilities.',
  ),
  Hostel(
    name: 'Royal Lodge',
    location: 'Tema, Ghana',
    price: 1500,
    rating: 4.6,
    reviews: 98,
    gender: 'Female',
    about:
        'A calm female hostel with spacious rooms, study areas '
        'and 24-hour security.',
  ),
  Hostel(
    name: 'Campus View',
    location: 'Legon, Accra',
    price: 950,
    rating: 4.5,
    reviews: 76,
    gender: 'Male',
    about:
        'Affordable male hostel a short walk from campus, with '
        'reliable water and Wi-Fi.',
  ),
];

class RoomType {
  final String name;
  final double price;
  final int totalRooms;
  bool available;

  RoomType({
    required this.name,
    required this.price,
    required this.totalRooms,
    this.available = true,
  });
}

List<RoomType> sampleRooms() => [
      RoomType(name: 'Single Room', price: 1200, totalRooms: 12),
      RoomType(name: 'Double Room', price: 800, totalRooms: 8),
      RoomType(name: 'Shared Room', price: 500, totalRooms: 10, available: false),
    ];

class Booking {
  final String id;
  final String hostel;
  final String student;
  final String checkIn;
  final String checkOut;
  final double amount;
  String status; // Pending, Confirmed, Declined, Completed

  Booking({
    required this.id,
    required this.hostel,
    required this.student,
    required this.checkIn,
    required this.checkOut,
    required this.amount,
    required this.status,
  });
}

List<Booking> sampleBookings() => [
      Booking(
        id: '#RES123456',
        hostel: 'Sunrise Hostel',
        student: 'John Doe',
        checkIn: '12 Apr 2025',
        checkOut: '18 Apr 2025',
        amount: 1200,
        status: 'Confirmed',
      ),
      Booking(
        id: '#RES123457',
        hostel: 'Royal Lodge',
        student: 'Sarah Lee',
        checkIn: '21 Apr 2025',
        checkOut: '25 Apr 2025',
        amount: 1500,
        status: 'Pending',
      ),
      Booking(
        id: '#RES123458',
        hostel: 'Campus View',
        student: 'James Brown',
        checkIn: '01 May 2025',
        checkOut: '07 May 2025',
        amount: 950,
        status: 'Completed',
      ),
    ];

// The hostel photo already used in student_dashboard.dart / welcome_page.dart
const hostelImage = 'assets/images/af94dc9f1348574d0539f1169a825953.jpg';
