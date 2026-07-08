import 'package:flutter/material.dart';
import 'package:travelgo/data/models/destination.dart';
import 'package:travelgo/data/models/mock_data.dart';

class DestinationDetailScreen extends StatelessWidget {
  final String destinationId;

  const DestinationDetailScreen({super.key, required this.destinationId});

  @override
  Widget build(BuildContext context) {
    final destination = MockData.destinations.firstWhere(
      (d) => d.id == destinationId,
      orElse: () => MockData.destinations.first, // fallback
    );

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context, destination),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(destination),
                  const SizedBox(height: 20),
                  _buildQuickInfo(destination),
                  const SizedBox(height: 24),
                  const Text('About', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(
                    destination.description,
                    style: const TextStyle(height: 1.5, color: Colors.grey, fontSize: 16),
                  ),
                  const SizedBox(height: 30),
                  const Text('Facilities', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  _buildFacilities(),
                  const SizedBox(height: 100), // spacing for bottom bar
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: _buildBottomBar(destination),
    );
  }

  Widget _buildSliverAppBar(BuildContext context, Destination destination) {
    return SliverAppBar(
      expandedHeight: 350.0,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(destination.imageUrl, fit: BoxFit.cover),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.5)],
                ),
              ),
            ),
          ],
        ),
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.favorite_border, color: Colors.white),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildHeader(Destination destination) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                destination.name,
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.location_on, color: Colors.grey, size: 16),
                  const SizedBox(width: 4),
                  Text(destination.location, style: const TextStyle(color: Colors.grey, fontSize: 16)),
                ],
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.amber.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 18),
              const SizedBox(width: 4),
              Text(
                destination.rating.toString(),
                style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildQuickInfo(Destination destination) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildInfoCard(Icons.category, 'Category', destination.category),
        _buildInfoCard(Icons.reviews, 'Reviews', '${destination.reviewCount}'),
        _buildInfoCard(Icons.monetization_on, 'Est. Budget', 'Rp ${destination.estimatedBudget ~/ 1000}K'),
      ],
    );
  }

  Widget _buildInfoCard(IconData icon, String title, String value) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.teal.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.teal),
        ),
        const SizedBox(height: 8),
        Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildFacilities() {
    final facilities = ['WiFi', 'Parking', 'Restaurant', 'Guide'];
    final icons = [Icons.wifi, Icons.local_parking, Icons.restaurant, Icons.person];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: List.generate(
        facilities.length,
        (index) => Chip(
          avatar: Icon(icons[index], size: 18, color: Colors.teal),
          label: Text(facilities[index]),
          backgroundColor: Colors.grey.withOpacity(0.1),
          side: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildBottomBar(Destination destination) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, -5),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Estimated Budget', style: TextStyle(color: Colors.grey)),
              Text(
                'Rp ${destination.estimatedBudget ~/ 1000}K',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal),
              ),
            ],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text('Add to Trip Planner', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}
