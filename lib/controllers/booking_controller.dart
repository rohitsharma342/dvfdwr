import 'package:flutter/material.dart';
import '../models/service_model.dart';
import '../models/booking_model.dart';
import '../data/static_data.dart';

class BookingController extends ChangeNotifier {
  DateTime? _selectedDate;
  String? _selectedTimeSlot;
  bool _isLoading = false;
  String? _errorMessage;
  List<String> _availableTimeSlots = [];

  DateTime? get selectedDate => _selectedDate;
  String? get selectedTimeSlot => _selectedTimeSlot;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<String> get availableTimeSlots => _availableTimeSlots;

  void setSelectedDate(DateTime date) {
    _selectedDate = date;
    _loadAvailableTimeSlots();
    notifyListeners();
  }

  void setSelectedTimeSlot(String? timeSlot) {
    _selectedTimeSlot = timeSlot;
    notifyListeners();
  }

  void _loadAvailableTimeSlots() {
    _availableTimeSlots = StaticData.timeSlots;
    _selectedTimeSlot = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void reset() {
    _selectedDate = null;
    _selectedTimeSlot = null;
    _availableTimeSlots = [];
    _errorMessage = null;
    notifyListeners();
  }

  Future<BookingModel?> confirmBooking(ServiceModel service) async {
    if (_selectedDate == null || _selectedTimeSlot == null) {
      _errorMessage = 'Please select a date and time slot';
      notifyListeners();
      return null;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    final booking = BookingModel(
      id: 'booking_${DateTime.now().millisecondsSinceEpoch}',
      serviceId: service.id,
      serviceName: service.title,
      serviceImage: service.images.first,
      providerName: service.providerName,
      bookingDate: _selectedDate!,
      timeSlot: _selectedTimeSlot!,
      price: service.price,
      status: BookingStatus.confirmed,
      createdAt: DateTime.now(),
    );

    _isLoading = false;
    notifyListeners();

    return booking;
  }
}