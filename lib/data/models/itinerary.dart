class ItineraryActivity {
  final String id;
  final String tripId;
  final int dayNumber;
  final String name;
  final String time;
  final String location;
  final String notes;
  final String labelColor;

  ItineraryActivity({
    required this.id,
    required this.tripId,
    required this.dayNumber,
    required this.name,
    required this.time,
    required this.location,
    this.notes = '',
    this.labelColor = '#008080', // Default Teal
  });

  factory ItineraryActivity.fromJson(Map<dynamic, dynamic> json) {
    return ItineraryActivity(
      id: json['id'],
      tripId: json['tripId'],
      dayNumber: json['dayNumber'],
      name: json['name'],
      time: json['time'],
      location: json['location'],
      notes: json['notes'] ?? '',
      labelColor: json['labelColor'] ?? '#008080',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tripId': tripId,
      'dayNumber': dayNumber,
      'name': name,
      'time': time,
      'location': location,
      'notes': notes,
      'labelColor': labelColor,
    };
  }
}
