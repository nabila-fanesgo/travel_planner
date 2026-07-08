import 'package:travelgo/core/network/api_client.dart';
import 'package:travelgo/core/network/api_response.dart';
import 'package:travelgo/data/models/trip.dart';
import 'package:travelgo/data/local_db/hive_service.dart';
import 'package:flutter/foundation.dart';

class TripRepository {
  final ApiClient _apiClient;
  final bool _useLocalFirst = true;

  TripRepository(this._apiClient);

  Future<List<Trip>> getTrips() async {
    if (_useLocalFirst) {
      return HiveService.getTrips();
    }

    try {
      final response = await _apiClient.get('/trips');
      final apiResponse = ApiResponse<List<Trip>>.fromJson(
        response.data,
        (data) => (data as List).map((e) => Trip.fromJson(e)).toList(),
      );

      if (apiResponse.success && apiResponse.data != null) {
        return apiResponse.data!;
      } else {
        throw Exception(apiResponse.message);
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching trips from API: $e');
      }
      rethrow;
    }
  }

  Future<void> createTrip(Trip trip) async {
    // 1. Save locally first (offline-first approach)
    await HiveService.saveTrip(trip);
    
    // 2. Try to sync with API
    if (!_useLocalFirst) {
      try {
        final response = await _apiClient.post('/trips', data: trip.toJson());
        final apiResponse = ApiResponse<Trip>.fromJson(
          response.data,
          (data) => Trip.fromJson(data),
        );
        if (!apiResponse.success) {
          throw Exception(apiResponse.message);
        }
      } catch (e) {
        if (kDebugMode) {
          print('Failed to sync trip to API: $e');
        }
        // Handle sync failure queue here if needed
      }
    }
  }

  Future<void> deleteTrip(String id) async {
    await HiveService.deleteTrip(id);

    if (!_useLocalFirst) {
      try {
        await _apiClient.delete('/trips/$id');
      } catch (e) {
        if (kDebugMode) {
          print('Failed to delete trip from API: $e');
        }
      }
    }
  }
}
