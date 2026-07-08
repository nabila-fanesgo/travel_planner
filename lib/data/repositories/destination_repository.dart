import 'package:travelgo/core/network/api_client.dart';
import 'package:travelgo/core/network/api_response.dart';
import 'package:travelgo/data/models/destination.dart';
import 'package:travelgo/data/models/mock_data.dart';
import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';

class DestinationRepository {
  final ApiClient _apiClient;

  DestinationRepository(this._apiClient);

  Future<List<Destination>> getDestinations() async {
    try {
      final response = await _apiClient.get('/destinations');
      final apiResponse = ApiResponse<List<dynamic>>.fromJson(
        response.data,
        (data) => data,
      );

      if (apiResponse.success && apiResponse.data != null) {
        return apiResponse.data!.map((e) => Destination.fromJson(e)).toList();
      } else {
        throw Exception(apiResponse.message.isNotEmpty ? apiResponse.message : 'Failed to load destinations');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching destinations: $e');
      }
      rethrow;
    }
  }

    Future<Destination> getDestinationById(String id) async {
      try {
        final response = await _apiClient.get('/destinations/$id');
        final apiResponse = ApiResponse<Destination>.fromJson(
          response.data,
          (data) => Destination.fromJson(data),
        );

        if (apiResponse.success && apiResponse.data != null) {
          return apiResponse.data!;
        } else {
          throw Exception(apiResponse.message);
        }
      } catch (e) {
        rethrow;
      }
    }

    Future<void> createDestination(Map<String, dynamic> data, {List<int>? imageBytes, String? imageName}) async {
      try {
        dynamic requestData;
        
        if (imageBytes != null && imageName != null) {
          final formData = FormData.fromMap({
            ...data,
            'image': MultipartFile.fromBytes(imageBytes, filename: imageName),
          });
          requestData = formData;
        } else {
          requestData = data;
        }

        final response = await _apiClient.post('/destinations', data: requestData);
        final apiResponse = ApiResponse<Destination>.fromJson(
          response.data,
          (d) => Destination.fromJson(d),
        );

        if (!apiResponse.success) {
          throw Exception(apiResponse.message.isNotEmpty ? apiResponse.message : 'Failed to create destination');
        }
      } catch (e) {
        if (kDebugMode) {
          print('Error creating destination: $e');
        }
        rethrow;
      }
    }

  Future<void> updateDestination(String id, Map<String, dynamic> data, {List<int>? imageBytes, String? imageName}) async {
    try {
      dynamic requestData;
      
      if (imageBytes != null && imageName != null) {
        final formData = FormData.fromMap({
          ...data,
          '_method': 'PUT', // Spoofing for Laravel
          'image': MultipartFile.fromBytes(imageBytes, filename: imageName),
        });
        requestData = formData;
      } else {
        requestData = data;
        requestData['_method'] = 'PUT'; 
      }

      final response = await _apiClient.post('/destinations/$id', data: requestData);
      final apiResponse = ApiResponse<Destination>.fromJson(
        response.data,
        (d) => Destination.fromJson(d),
      );

      if (!apiResponse.success) {
        throw Exception(apiResponse.message.isNotEmpty ? apiResponse.message : 'Failed to update destination');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error updating destination: $e');
      }
      rethrow;
    }
  }

  Future<void> deleteDestination(String id) async {
    try {
      final response = await _apiClient.delete('/destinations/$id');
      final apiResponse = ApiResponse<dynamic>.fromJson(
        response.data,
        (data) => data,
      );

      if (!apiResponse.success) {
        throw Exception(apiResponse.message.isNotEmpty ? apiResponse.message : 'Failed to delete destination');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error deleting destination: $e');
      }
      rethrow;
    }
  }
}
