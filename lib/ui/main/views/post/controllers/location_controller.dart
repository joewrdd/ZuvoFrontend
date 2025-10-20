import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:zuvo/ui/main/views/post/models/location_model.dart';
import 'package:zuvo/utils/popups/loaders.dart';

class LocationController extends GetxController {
  static LocationController get instance => Get.find();

  final RxList<LocationModel> nearbyLocations = <LocationModel>[].obs;
  final RxList<LocationModel> searchResults = <LocationModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isSearching = false.obs;
  final RxString searchQuery = ''.obs;

  Position? currentPosition;
  String? _apiKey;

  // Getters
  bool get hasApiKey => _apiKey != null;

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
      Loaders.errorSnackBar(
        title: 'Error',
        message: 'Error initializing API key',
      );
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
      Loaders.errorSnackBar(title: 'Error', message: 'Error getting location');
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
                .take(20)
                .map(
                  (place) =>
                      LocationModel.fromGooglePlace(place, currentPosition),
                )
                .toList();

        locations.sort((a, b) => (a.distance ?? 0).compareTo(b.distance ?? 0));

        nearbyLocations.value = locations;
      }
    } catch (e) {
      Loaders.errorSnackBar(
        title: 'Error',
        message: 'Error loading nearby locations',
      );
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

      String locationParam = '';
      if (currentPosition != null) {
        locationParam = '&location=${currentPosition!.latitude},${currentPosition!.longitude}&radius=50000';
      }
      
      final url = Uri.parse(
        'https://maps.googleapis.com/maps/api/place/textsearch/json?'
        'query=$query$locationParam&'
        'key=$_apiKey',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        // Check for API errors
        if (data['status'] == 'REQUEST_DENIED') {
          Loaders.errorSnackBar(
            title: 'Location Service Error',
            message: 'Google Places API billing not enabled',
          );
          return;
        }
        
        final results = data['results'] as List;

        List<LocationModel> locations =
            results
                .take(20)
                .map(
                  (place) =>
                      LocationModel.fromTextSearch(place, currentPosition),
                )
                .toList();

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
      Loaders.errorSnackBar(
        title: 'Error',
        message: 'Error searching locations',
      );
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
