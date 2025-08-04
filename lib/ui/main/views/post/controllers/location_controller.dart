import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class LocationModel {
  final String name;
  final String address;
  final double? distance;
  final double? latitude;
  final double? longitude;
  final String? placeId;

  LocationModel({
    required this.name,
    required this.address,
    this.distance,
    this.latitude,
    this.longitude,
    this.placeId,
  });

  factory LocationModel.fromGooglePlace(
    Map<String, dynamic> json,
    Position? currentPosition,
  ) {
    final geometry = json['geometry'];
    final location = geometry?['location'];
    final lat = location?['lat']?.toDouble();
    final lng = location?['lng']?.toDouble();

    double? distance;
    if (currentPosition != null && lat != null && lng != null) {
      distance =
          Geolocator.distanceBetween(
            currentPosition.latitude,
            currentPosition.longitude,
            lat,
            lng,
          ) /
          1000;
    }

    return LocationModel(
      name: json['name'] ?? '',
      address: json['vicinity'] ?? json['formatted_address'] ?? '',
      distance: distance,
      latitude: lat,
      longitude: lng,
      placeId: json['place_id'],
    );
  }

  factory LocationModel.fromTextSearch(
    Map<String, dynamic> json,
    Position? currentPosition,
  ) {
    final geometry = json['geometry'];
    final location = geometry?['location'];
    final lat = location?['lat']?.toDouble();
    final lng = location?['lng']?.toDouble();

    double? distance;
    if (currentPosition != null && lat != null && lng != null) {
      distance =
          Geolocator.distanceBetween(
            currentPosition.latitude,
            currentPosition.longitude,
            lat,
            lng,
          ) /
          1000;
    }

    return LocationModel(
      name: json['name'] ?? '',
      address: json['formatted_address'] ?? '',
      distance: distance,
      latitude: lat,
      longitude: lng,
      placeId: json['place_id'],
    );
  }
}

class LocationController extends GetxController {
  static LocationController get instance => Get.find();

  final RxList<LocationModel> nearbyLocations = <LocationModel>[].obs;
  final RxList<LocationModel> searchResults = <LocationModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isSearching = false.obs;
  final RxString searchQuery = ''.obs;

  Position? currentPosition;
  String? _apiKey;

  @override
  void onInit() {
    super.onInit();
    _initializeApiKey();
    getCurrentLocationAndNearbyPlaces();
  }

  void _initializeApiKey() {
    try {
      _apiKey = dotenv.env['GOOGLE_PLACES_API'];
    } catch (e) {
      print('Error loading API key: $e');
    }
  }

  Future<void> getCurrentLocationAndNearbyPlaces() async {
    try {
      isLoading.value = true;

      if (await requestLocationPermission()) {
        currentPosition = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
            distanceFilter: 100,
          ),
        );

        await loadNearbyLocations();
      }
    } catch (e) {
      print('Error getting location: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> requestLocationPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }

  Future<void> loadNearbyLocations() async {
    if (currentPosition == null || _apiKey == null) return;

    try {
      final url = Uri.parse(
        'https://maps.googleapis.com/maps/api/place/nearbysearch/json?'
        'location=${currentPosition!.latitude},${currentPosition!.longitude}&'
        'radius=5000&'
        'type=establishment&'
        'key=$_apiKey',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final results = data['results'] as List;

        List<LocationModel> locations =
            results
                .take(20) // Get top 20 closest locations
                .map(
                  (place) =>
                      LocationModel.fromGooglePlace(place, currentPosition),
                )
                .toList();

        // Sort by distance
        locations.sort((a, b) => (a.distance ?? 0).compareTo(b.distance ?? 0));

        nearbyLocations.value = locations;
      }
    } catch (e) {
      print('Error loading nearby locations: $e');
    }
  }

  void searchLocations(String query) async {
    if (query.isEmpty) {
      isSearching.value = false;
      searchResults.clear();
      return;
    }

    searchQuery.value = query;
    isSearching.value = true;

    try {
      if (_apiKey == null) return;

      final url = Uri.parse(
        'https://maps.googleapis.com/maps/api/place/textsearch/json?'
        'query=$query&'
        'location=${currentPosition?.latitude ?? 0},${currentPosition?.longitude ?? 0}&'
        'radius=50000&'
        'key=$_apiKey',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final results = data['results'] as List;

        List<LocationModel> locations =
            results
                .take(20)
                .map(
                  (place) =>
                      LocationModel.fromTextSearch(place, currentPosition),
                )
                .toList();

        // Sort by distance if we have current position
        if (currentPosition != null) {
          locations.sort(
            (a, b) => (a.distance ?? double.infinity).compareTo(
              b.distance ?? double.infinity,
            ),
          );
        }

        searchResults.value = locations;
      }
    } catch (e) {
      print('Error searching locations: $e');
    }
  }

  List<LocationModel> get displayedLocations {
    if (isSearching.value && searchQuery.value.isNotEmpty) {
      return searchResults;
    }
    return nearbyLocations;
  }

  void clearSearch() {
    searchQuery.value = '';
    isSearching.value = false;
    searchResults.clear();
  }

  String formatDistance(double? distance) {
    if (distance == null) return '';
    if (distance < 1) {
      return '${(distance * 1000).round()}m';
    }
    return '${distance.toStringAsFixed(1)}km';
  }
}
