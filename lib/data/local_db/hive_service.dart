import 'package:hive_flutter/hive_flutter.dart';
import 'package:travelgo/data/models/trip.dart';
import 'package:travelgo/data/models/itinerary.dart';
import 'package:travelgo/data/models/expense.dart';

class HiveService {
  static const String tripsBoxName = 'tripsBox';
  static const String itineraryBoxName = 'itineraryBox';
  static const String expenseBoxName = 'expenseBox';
  static const String userBoxName = 'userBox';

  static Future<void> initBoxes() async {
    await Hive.openBox<Map<dynamic, dynamic>>(tripsBoxName);
    await Hive.openBox<Map<dynamic, dynamic>>(itineraryBoxName);
    await Hive.openBox<Map<dynamic, dynamic>>(expenseBoxName);
    await Hive.openBox<String>(userBoxName);
  }

  // --- Trips ---
  static List<Trip> getTrips() {
    final box = Hive.box<Map<dynamic, dynamic>>(tripsBoxName);
    return box.values.map((json) => Trip.fromJson(json)).toList();
  }

  static Future<void> saveTrip(Trip trip) async {
    final box = Hive.box<Map<dynamic, dynamic>>(tripsBoxName);
    await box.put(trip.id, trip.toJson());
  }

  static Future<void> deleteTrip(String id) async {
    final box = Hive.box<Map<dynamic, dynamic>>(tripsBoxName);
    await box.delete(id);
    // Also delete associated itinerary
    final itBox = Hive.box<Map<dynamic, dynamic>>(itineraryBoxName);
    final keysToDelete = itBox.keys.where((key) {
      final act = ItineraryActivity.fromJson(itBox.get(key)!);
      return act.tripId == id;
    }).toList();
    await itBox.deleteAll(keysToDelete);
  }

  // --- Itinerary ---
  static List<ItineraryActivity> getItinerary(String tripId) {
    final box = Hive.box<Map<dynamic, dynamic>>(itineraryBoxName);
    return box.values
        .map((json) => ItineraryActivity.fromJson(json))
        .where((act) => act.tripId == tripId)
        .toList()
        ..sort((a, b) => a.time.compareTo(b.time)); // simplistic sorting
  }

  static Future<void> saveItineraryActivity(ItineraryActivity activity) async {
    final box = Hive.box<Map<dynamic, dynamic>>(itineraryBoxName);
    await box.put(activity.id, activity.toJson());
  }

  // --- Expenses ---
  static List<Expense> getExpenses(String tripId) {
    final box = Hive.box<Map<dynamic, dynamic>>(expenseBoxName);
    return box.values
        .map((json) => Expense.fromJson(json))
        .where((exp) => exp.tripId == tripId)
        .toList()
        ..sort((a, b) => b.date.compareTo(a.date)); // descending
  }

  static Future<void> saveExpense(Expense expense) async {
    final box = Hive.box<Map<dynamic, dynamic>>(expenseBoxName);
    await box.put(expense.id, expense.toJson());
  }

  // --- User / Role ---
  static String? getRole() {
    final box = Hive.box<String>(userBoxName);
    return box.get('role');
  }

  static Future<void> saveRole(String role) async {
    final box = Hive.box<String>(userBoxName);
    await box.put('role', role);
  }

  static Future<void> clearRole() async {
    final box = Hive.box<String>(userBoxName);
    await box.delete('role');
  }
}
