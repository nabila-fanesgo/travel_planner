class Expense {
  final String id;
  final String tripId;
  final double amount;
  final String category;
  final DateTime date;
  final String location;
  final String notes;

  Expense({
    required this.id,
    required this.tripId,
    required this.amount,
    required this.category,
    required this.date,
    this.location = '',
    this.notes = '',
  });

  factory Expense.fromJson(Map<dynamic, dynamic> json) {
    return Expense(
      id: json['id'],
      tripId: json['tripId'],
      amount: (json['amount'] as num).toDouble(),
      category: json['category'],
      date: DateTime.parse(json['date']),
      location: json['location'] ?? '',
      notes: json['notes'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tripId': tripId,
      'amount': amount,
      'category': category,
      'date': date.toIso8601String(),
      'location': location,
      'notes': notes,
    };
  }
}
