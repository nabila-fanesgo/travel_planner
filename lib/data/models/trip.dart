class Trip {
  final String id;
  final String name;
  final String coverImage;
  final String destination;
  final DateTime startDate;
  final DateTime endDate;
  final double budget;
  final String status; // 'Planning', 'Ongoing', 'Completed'
  final String notes;

  Trip({
    required this.id,
    required this.name,
    required this.coverImage,
    required this.destination,
    required this.startDate,
    required this.endDate,
    required this.budget,
    required this.status,
    this.notes = '',
  });

  factory Trip.fromJson(Map<dynamic, dynamic> json) {
    return Trip(
      id: json['id'],
      name: json['name'],
      coverImage: json['coverImage'],
      destination: json['destination'],
      startDate: DateTime.parse(json['startDate']),
      endDate: DateTime.parse(json['endDate']),
      budget: (json['budget'] as num).toDouble(),
      status: json['status'],
      notes: json['notes'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'coverImage': coverImage,
      'destination': destination,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'budget': budget,
      'status': status,
      'notes': notes,
    };
  }
}
