import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:travelgo/core/providers/auth_provider.dart';
import 'package:travelgo/core/providers/api_provider.dart';
import 'package:travelgo/data/models/destination.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(authProvider);
    final isAdmin = role == 'admin';

    if (isAdmin) {
      return _buildAdminLayout(context, ref);
    } else {
      return _buildVisitorLayout(context, ref);
    }
  }

  // ==========================================
  // VISITOR LAYOUT
  // ==========================================
  Widget _buildVisitorLayout(BuildContext context, WidgetRef ref) {
    final destinationsAsync = ref.watch(destinationsProvider);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context, ref, false),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                _buildSectionTitle('Categories'),
                _buildCategories(),
                const SizedBox(height: 30),
                
                destinationsAsync.when(
                  data: (destinations) {
                    final trending = destinations.where((d) => d.isTrending).toList();
                    final popular = destinations.where((d) => d.isPopular).toList();
                    
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSectionTitle('Trending Destinations'),
                        _buildDestinationHorizontalList(trending),
                        const SizedBox(height: 30),
                        _buildSectionTitle('Popular Destinations'),
                        _buildDestinationHorizontalList(popular),
                      ],
                    );
                  },
                  loading: () => const Center(child: Padding(padding: EdgeInsets.all(32), child: CircularProgressIndicator())),
                  error: (error, stack) => Center(child: Text('Error: $error')),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context, WidgetRef ref, bool isAdmin) {
    final displayRole = isAdmin ? 'Admin' : 'Pengunjung';

    return SliverAppBar(
      expandedHeight: 280.0,
      floating: false,
      pinned: true,
      iconTheme: const IconThemeData(color: Colors.white),
      actions: [
        Chip(
          label: Text(displayRole, style: const TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: Colors.teal.withOpacity(0.8),
          labelStyle: const TextStyle(color: Colors.white),
          side: BorderSide.none,
        ),
        IconButton(
          icon: const Icon(Icons.logout),
          tooltip: 'Logout',
          onPressed: () async {
            await ref.read(authProvider.notifier).logout();
            if (context.mounted) {
              context.go('/login');
            }
          },
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        title: const Text('Discover Your Next Adventure', 
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?w=1200&q=80',
              fit: BoxFit.cover,
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                ),
              ),
            ),
            Positioned(
              bottom: 60,
              left: 20,
              right: 20,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: 'Where do you want to go?',
                    prefixIcon: Icon(Icons.search, color: Colors.teal),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategories() {
    final categories = ['Pantai', 'Gunung', 'Budaya', 'Sejarah', 'Kuliner', 'Diving', 'Hotel', 'Restoran'];
    final icons = [Icons.beach_access, Icons.landscape, Icons.temple_buddhist, Icons.account_balance, Icons.restaurant, Icons.scuba_diving, Icons.hotel, Icons.restaurant_menu];
    
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: InkWell(
              onTap: () {
                context.go('/explore?category=${categories[index]}');
              },
              borderRadius: BorderRadius.circular(16),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.teal.withOpacity(0.1),
                    child: Icon(icons[index], color: Colors.teal, size: 30),
                  ),
                  const SizedBox(height: 8),
                  Text(categories[index], style: const TextStyle(fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDestinationHorizontalList(List<Destination> destinations) {
    return SizedBox(
      height: 250,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        itemCount: destinations.length,
        itemBuilder: (context, index) {
          final dest = destinations[index];
          return GestureDetector(
            onTap: () {
              context.push('/explore/detail/${dest.id}');
            },
            child: Container(
              width: 200,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: dest.imageUrl.startsWith('http') ? NetworkImage(dest.imageUrl) as ImageProvider : AssetImage(dest.imageUrl),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 15,
                  left: 15,
                  right: 15,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        dest.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.location_on, color: Colors.white70, size: 14),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              dest.location,
                              style: const TextStyle(color: Colors.white70, fontSize: 12),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            dest.rating.toString(),
                            style: const TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          );
        },
      ),
    );
  }

  // ==========================================
  // ADMIN LAYOUT
  // ==========================================
  Widget _buildAdminLayout(BuildContext context, WidgetRef ref) {
    final destinationsAsync = ref.watch(destinationsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.amber.shade700,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () async {
              await ref.read(authProvider.notifier).logout();
              if (context.mounted) {
                context.go('/login');
              }
            },
          ),
        ],
      ),
        body: destinationsAsync.when(
          data: (destinations) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Stats Row
                  Row(
                    children: [
                      Expanded(child: _buildStatCard('Total Users', '120', Icons.people, Colors.blue)),
                      const SizedBox(width: 16),
                      Expanded(child: _buildStatCard('Destinations', '${destinations.length}', Icons.map, Colors.green)),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  _buildSectionTitle('Quick Actions'),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: [
                      _buildActionCard(
                        title: 'Add Destination',
                        icon: Icons.add_location_alt,
                        color: Colors.amber.shade700,
                        onTap: () => context.push('/admin/add-destination'),
                      ),
                      _buildActionCard(
                        title: 'Manage Users',
                        icon: Icons.admin_panel_settings,
                        color: Colors.teal,
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Coming soon!')));
                        },
                      ),
                      _buildActionCard(
                        title: 'Manage Trips',
                        icon: Icons.card_travel,
                        color: Colors.indigo,
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Coming soon!')));
                        },
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 30),
                  _buildSectionTitle('Recent Destinations'),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: destinations.length > 3 ? 3 : destinations.length,
                    itemBuilder: (context, index) {
                      // Reverse order to show newest first
                      final dest = destinations[destinations.length - 1 - index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: dest.imageUrl.startsWith('http') 
                            ? CircleAvatar(backgroundImage: NetworkImage(dest.imageUrl))
                            : CircleAvatar(backgroundImage: AssetImage(dest.imageUrl)),
                          title: Text(dest.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text(dest.location),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.amber), 
                                onPressed: () {
                                  context.push('/admin/edit-destination', extra: dest);
                                }
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red), 
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: const Text('Delete Destination?'),
                                      content: Text('Are you sure you want to delete ${dest.name}?'),
                                      actions: [
                                        TextButton(
                                          onPressed: () => context.pop(),
                                          child: const Text('Cancel'),
                                        ),
                                        TextButton(
                                          onPressed: () async {
                                            context.pop();
                                            try {
                                              await ref.read(destinationRepositoryProvider).deleteDestination(dest.id);
                                              ref.invalidate(destinationsProvider);
                                              if (context.mounted) {
                                                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Deleted successfully')));
                                              }
                                            } catch (e) {
                                              if (context.mounted) {
                                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
                                              }
                                            }
                                          },
                                          child: const Text('Delete', style: TextStyle(color: Colors.red)),
                                        ),
                                      ],
                                    ),
                                  );
                                }
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  )
                ],
              ),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stack) => Center(child: Text('Error: $error')),
        ),
    );
  }

  Widget _buildStatCard(String title, String count, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, size: 40, color: color),
          const SizedBox(height: 12),
          Text(count, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 4),
          Text(title, style: TextStyle(color: Colors.grey.shade800, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildActionCard({required String title, required IconData icon, required Color color, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.grey.shade200, blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: color.withOpacity(0.1),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 12),
            Text(title, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
