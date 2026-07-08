import 'package:flutter/material.dart';
import 'package:travelgo/data/local_db/hive_service.dart';
import 'package:travelgo/data/models/trip.dart';
import 'package:travelgo/data/models/itinerary.dart';
import 'package:travelgo/features/budget/budget_tab.dart';

class TripDetailScreen extends StatefulWidget {
  final String tripId;

  const TripDetailScreen({super.key, required this.tripId});

  @override
  State<TripDetailScreen> createState() => _TripDetailScreenState();
}

class _TripDetailScreenState extends State<TripDetailScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  Trip? _trip;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _loadTrip();
  }

  void _loadTrip() {
    final trips = HiveService.getTrips();
    setState(() {
      _trip = trips.firstWhere((t) => t.id == widget.tripId);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_trip == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              expandedHeight: 250.0,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(_trip!.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(_trip!.coverImage, fit: BoxFit.cover),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              bottom: TabBar(
                controller: _tabController,
                isScrollable: true,
                indicatorColor: Colors.teal,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white70,
                tabs: const [
                  Tab(text: 'Itinerary'),
                  Tab(text: 'Budget'),
                  Tab(text: 'Checklist'),
                  Tab(text: 'Journal'),
                ],
              ),
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildItineraryTab(),
            BudgetTab(trip: _trip!),
            _buildPlaceholderTab('Checklist'),
            _buildPlaceholderTab('Journal'),
          ],
        ),
      ),
    );
  }
  
  Widget _buildItineraryTab() {
    final activities = HiveService.getItinerary(widget.tripId);
    
    return Column(
      children: [
        if (activities.isEmpty)
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('No activities planned yet.', style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: _showAddActivityDialog,
                    child: const Text('Add Activity'),
                  ),
                ],
              ),
            ),
          )
        else
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: activities.length,
              itemBuilder: (context, index) {
                final act = activities[index];
                return Card(
                  child: ListTile(
                    leading: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(act.time, style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    title: Text(act.name),
                    subtitle: Text(act.location),
                  ),
                );
              },
            ),
          ),
        if (activities.isNotEmpty)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton.icon(
              onPressed: _showAddActivityDialog,
              icon: const Icon(Icons.add),
              label: const Text('Add Activity'),
              style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
            ),
          ),
      ],
    );
  }

  void _showAddActivityDialog() {
    final nameController = TextEditingController();
    final timeController = TextEditingController(text: '10:00');
    final locController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Activity'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Activity Name (e.g. Surfing)'),
                ),
                TextField(
                  controller: timeController,
                  decoration: const InputDecoration(labelText: 'Time (e.g. 10:00)'),
                ),
                TextField(
                  controller: locController,
                  decoration: const InputDecoration(labelText: 'Location'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final newActivity = ItineraryActivity(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  tripId: widget.tripId,
                  dayNumber: 1, // hardcoded to Day 1 for now
                  name: nameController.text,
                  time: timeController.text,
                  location: locController.text,
                );
                await HiveService.saveItineraryActivity(newActivity);
                Navigator.pop(context);
                setState(() {}); // refresh UI
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildPlaceholderTab(String title) {
    return Center(child: Text('$title (Coming Soon)'));
  }
}
