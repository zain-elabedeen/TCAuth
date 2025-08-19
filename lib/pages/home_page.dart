import 'package:flutter/material.dart';
import 'package:tcg_grader_app/models/card_model.dart';
import 'package:tcg_grader_app/widgets/card_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  List<CardModel> _allCards = [];
  List<CardModel> _filteredCards = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadSampleData();
  }

  void _loadSampleData() {
    setState(() {
      _isLoading = true;
    });

    // Simulate loading data
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _allCards = [
          CardModel(
            id: '1',
            name: 'Charizard',
            set: 'Base Set',
            grade: 'PSA 10',
            imageUrl:
                'https://via.placeholder.com/300x400/FF6B6B/FFFFFF?text=Charizard',
            owner: 'John Doe',
            dateGraded: DateTime.now().subtract(const Duration(days: 5)),
            estimatedValue: 1500.0,
          ),
          CardModel(
            id: '2',
            name: 'Pikachu',
            set: 'Base Set',
            grade: 'PSA 9',
            imageUrl:
                'https://via.placeholder.com/300x400/FFD93D/000000?text=Pikachu',
            owner: 'Jane Smith',
            dateGraded: DateTime.now().subtract(const Duration(days: 10)),
            estimatedValue: 800.0,
          ),
          CardModel(
            id: '3',
            name: 'Blastoise',
            set: 'Base Set',
            grade: 'PSA 8',
            imageUrl:
                'https://via.placeholder.com/300x400/4ECDC4/FFFFFF?text=Blastoise',
            owner: 'Mike Johnson',
            dateGraded: DateTime.now().subtract(const Duration(days: 15)),
            estimatedValue: 600.0,
          ),
          CardModel(
            id: '4',
            name: 'Venusaur',
            set: 'Base Set',
            grade: 'PSA 10',
            imageUrl:
                'https://via.placeholder.com/300x400/95E1D3/000000?text=Venusaur',
            owner: 'Sarah Wilson',
            dateGraded: DateTime.now().subtract(const Duration(days: 20)),
            estimatedValue: 1200.0,
          ),
        ];
        _filteredCards = _allCards;
        _isLoading = false;
      });
    });
  }

  void _filterCards(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredCards = _allCards;
      } else {
        _filteredCards = _allCards.where((card) {
          return card.name.toLowerCase().contains(query.toLowerCase()) ||
              card.set.toLowerCase().contains(query.toLowerCase()) ||
              card.grade.toLowerCase().contains(query.toLowerCase()) ||
              card.owner.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TCG Card Grader',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              onChanged: _filterCards,
              decoration: InputDecoration(
                hintText: 'Search cards by name, set, grade, or owner...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[100],
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),

          // Stats Cards
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Total Cards',
                    _allCards.length.toString(),
                    Icons.collections,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    'PSA 10',
                    _allCards
                        .where((c) => c.grade == 'PSA 10')
                        .length
                        .toString(),
                    Icons.star,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    'Total Value',
                    '\$${_allCards.fold(0.0, (sum, card) => sum + card.estimatedValue).toStringAsFixed(0)}',
                    Icons.attach_money,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Cards List
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _filteredCards.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _filteredCards.length,
                    itemBuilder: (context, index) {
                      return CardItem(card: _filteredCards[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.blue, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
          Text(
            title,
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'No cards found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search terms',
            style: TextStyle(fontSize: 14, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
