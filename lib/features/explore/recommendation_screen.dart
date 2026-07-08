import 'package:flutter/material.dart';
import 'package:travelgo/data/models/destination.dart';
import 'package:travelgo/data/models/mock_data.dart';
import 'package:go_router/go_router.dart';

class RecommendationScreen extends StatefulWidget {
  const RecommendationScreen({super.key});

  @override
  State<RecommendationScreen> createState() => _RecommendationScreenState();
}

class _RecommendationScreenState extends State<RecommendationScreen> {
  double _budget = 2000000;
  String _preferredCategory = 'Pantai';
  bool _showResults = false;
  List<Destination> _recommended = [];

  void _calculateRecommendations() {
    setState(() {
      _showResults = true;
      _recommended = MockData.destinations.where((d) {
        return d.estimatedBudget <= _budget || d.category == _preferredCategory;
      }).toList();
      
      _recommended.sort((a, b) {
        // Boost score if matches category AND is within budget
        int scoreA = (a.category == _preferredCategory ? 2 : 0) + (a.estimatedBudget <= _budget ? 1 : 0);
        int scoreB = (b.category == _preferredCategory ? 2 : 0) + (b.estimatedBudget <= _budget ? 1 : 0);
        return scoreB.compareTo(scoreA); // descending
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Smart Recommendation')),
      body: _showResults ? _buildResults() : _buildForm(),
    );
  }

  Widget _buildForm() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Find your perfect destination!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          const Text('What is your maximum budget? (IDR)'),
          Slider(
            value: _budget,
            min: 500000,
            max: 10000000,
            divisions: 19,
            label: 'Rp ${_budget ~/ 1000}K',
            onChanged: (val) => setState(() => _budget = val),
          ),
          const SizedBox(height: 20),
          const Text('Preferred Activity Type'),
          DropdownButton<String>(
            value: _preferredCategory,
            isExpanded: true,
            items: ['Pantai', 'Gunung', 'Danau', 'Sejarah', 'Diving', 'Kuliner']
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (val) {
              if (val != null) setState(() => _preferredCategory = val);
            },
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: _calculateRecommendations,
            style: ElevatedButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              backgroundColor: Colors.teal,
              foregroundColor: Colors.white,
            ),
            child: const Text('Get Recommendations', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }

  Widget _buildResults() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Top Matches For You', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              TextButton(
                onPressed: () => setState(() => _showResults = false),
                child: const Text('Change Preferences'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _recommended.length,
            itemBuilder: (context, index) {
              final dest = _recommended[index];
              final score = (dest.category == _preferredCategory ? 60 : 0) + (dest.estimatedBudget <= _budget ? 40 : 0);
              
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(10),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(dest.imageUrl, width: 80, height: 80, fit: BoxFit.cover),
                  ),
                  title: Text(dest.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('Rp ${dest.estimatedBudget ~/ 1000}K • ${dest.category}'),
                  trailing: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: Colors.green.withOpacity(0.2), shape: BoxShape.circle),
                    child: Text('$score%', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                  ),
                  onTap: () {
                    context.push('/explore/detail/${dest.id}');
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
