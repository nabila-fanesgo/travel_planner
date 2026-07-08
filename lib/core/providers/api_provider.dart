import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travelgo/core/network/api_client.dart';
import 'package:travelgo/data/repositories/destination_repository.dart';
import 'package:travelgo/data/repositories/trip_repository.dart';
import 'package:travelgo/data/models/destination.dart';

// Provides the ApiClient instance
final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(ref);
});

// Provides the DestinationRepository
final destinationRepositoryProvider = Provider<DestinationRepository>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return DestinationRepository(apiClient);
});

// Provides the TripRepository
final tripRepositoryProvider = Provider<TripRepository>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return TripRepository(apiClient);
});

// Fetches all destinations from the API
final destinationsProvider = FutureProvider<List<Destination>>((ref) async {
  final repo = ref.watch(destinationRepositoryProvider);
  return await repo.getDestinations();
});
