import 'dart:convert';
import 'package:geolocator/geolocator.dart';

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

  String toLocationString() {
    if (name.isNotEmpty && address.isNotEmpty) {
      return '$name, $address';
    } else if (name.isNotEmpty) {
      return name;
    } else if (address.isNotEmpty) {
      return address;
    }
    return 'Unknown Location';
  }

  String toJsonString() {
    return jsonEncode(toJson());
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'address': address,
    'distance': distance,
    'latitude': latitude,
    'longitude': longitude,
    'place_id': placeId,
  };

  factory LocationModel.fromJsonString(String jsonString) {
    final json = jsonDecode(jsonString) as Map<String, dynamic>;
    return LocationModel.fromJson(json);
  }

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      name: json['name'] ?? '',
      address: json['address'] ?? '',
      distance: json['distance']?.toDouble(),
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
      placeId: json['place_id'],
    );
  }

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

  @override
  String toString() => toLocationString();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocationModel &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          address == other.address &&
          placeId == other.placeId;

  @override
  int get hashCode => name.hashCode ^ address.hashCode ^ placeId.hashCode;
}
