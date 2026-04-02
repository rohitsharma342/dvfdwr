import 'package:flutter/material.dart';
import '../models/service_model.dart';
import '../models/booking_model.dart';
import '../data/static_data.dart';

class DashboardController extends ChangeNotifier {
  List<ServiceModel> _allServices = [];
  List<ServiceModel> _filteredServices = [];
  List<ServiceModel> _trendingServices = [];
  List<BookingModel> _upcomingBookings = [];
  List<ServiceModel> _savedServices = [];
  List<String> _categories = [];
  String _selectedCategory = 'All';
  String _searchQuery = '';
  bool _isLoading = false;
  int _notificationCount = 3;

  List<ServiceModel> get allServices => _allServices;
  List<ServiceModel> get filteredServices => _filteredServices;
  List<ServiceModel> get trendingServices => _trendingServices;
  List<BookingModel> get upcomingBookings => _upcomingBookings;
  List<ServiceModel> get savedServices => _savedServices;
  List<String> get categories => _categories;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;
  int get notificationCount => _notificationCount;

  Future<void> loadData() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    _allServices = StaticData.services;
    _trendingServices = _allServices.where((s) => s.isTrending).toList();
    _upcomingBookings = StaticData.bookings
        .where((b) => b.status == BookingStatus.confirmed || b.status == BookingStatus.pending)
        .toList();
    _savedServices = StaticData.savedServices;
    _categories = ['All', ...StaticData.categories];
    _filteredServices = _allServices;

    _isLoading = false;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
  }

  void _applyFilters() {
    _filteredServices = _allServices.where((service) {
      final matchesSearch = _searchQuery.isEmpty ||
          service.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          service.description.toLowerCase().contains(_searchQuery.toLowerCase());

      final matchesCategory = _selectedCategory == 'All' ||
          service.category == _selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();

    notifyListeners();
  }

  void toggleSaveService(ServiceModel service) {
    final index = _savedServices.indexWhere((s) => s.id == service.id);
    if (index != -1) {
      _savedServices.removeAt(index);
    } else {
      _savedServices.add(service);
    }
    notifyListeners();
  }

  bool isServiceSaved(String serviceId) {
    return _savedServices.any((s) => s.id == serviceId);
  }

  void addBooking(BookingModel booking) {
    _upcomingBookings.insert(0, booking);
    notifyListeners();
  }

  void clearNotifications() {
    _notificationCount = 0;
    notifyListeners();
  }
}