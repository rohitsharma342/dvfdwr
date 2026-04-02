class BookingModel {
  final String id;
  final String serviceId;
  final String serviceName;
  final String serviceImage;
  final String providerName;
  final DateTime bookingDate;
  final String timeSlot;
  final double price;
  final BookingStatus status;
  final DateTime createdAt;

  BookingModel({
    required this.id,
    required this.serviceId,
    required this.serviceName,
    required this.serviceImage,
    required this.providerName,
    required this.bookingDate,
    required this.timeSlot,
    required this.price,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'serviceId': serviceId,
      'serviceName': serviceName,
      'serviceImage': serviceImage,
      'providerName': providerName,
      'bookingDate': bookingDate.toIso8601String(),
      'timeSlot': timeSlot,
      'price': price,
      'status': status.name,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'] ?? '',
      serviceId: json['serviceId'] ?? '',
      serviceName: json['serviceName'] ?? '',
      serviceImage: json['serviceImage'] ?? '',
      providerName: json['providerName'] ?? '',
      bookingDate: DateTime.parse(json['bookingDate']),
      timeSlot: json['timeSlot'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      status: BookingStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => BookingStatus.pending,
      ),
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

enum BookingStatus {
  pending,
  confirmed,
  completed,
  cancelled,
}