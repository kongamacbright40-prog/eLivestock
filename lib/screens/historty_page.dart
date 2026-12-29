
import 'package:flutter/material.dart';

// Represents one activity in the user's history.
class HistoryEntry {
  final String title;
  final String description;
  final String category;
  final String dateGroup;
  final String time;
  final IconData icon;

  const HistoryEntry({
    required this.title,
    required this.description,
    required this.category,
    required this.dateGroup,
    required this.time,
    required this.icon,
  });
}

// The History screen.
class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {

  // Categories available for filtering.
  final List<String> _filters = [
    'All',
    'Livestock',
    'Symptoms',
    'Diseases',
    'Treatments',
  ];

  // Current selected category.
  String _selectedFilter = 'All';

  // Text entered by the user.
  String _searchQuery = '';

  // Temporary sample records for our first interface.
  // These are demonstration data, not real saved history.
  final List<HistoryEntry> _entries = const [

    HistoryEntry(
      title: 'Newcastle Disease',
      description: 'Disease information • Poultry',
      category: 'Diseases',
      dateGroup: 'Today',
      time: '10:45 AM',
      icon: Icons.coronavirus_outlined,
    ),

    HistoryEntry(
      title: 'Droopy wings',
      description: 'Symptom search • Poultry',
      category: 'Symptoms',
      dateGroup: 'Today',
      time: '9:30 AM',
      icon: Icons.search,
    ),

    HistoryEntry(
      title: 'Poultry (Broiler)',
      description: 'Livestock information',
      category: 'Livestock',
      dateGroup: 'Yesterday',
      time: '4:20 PM',
      icon: Icons.pets,
    ),

    HistoryEntry(
      title: 'Medication & withdrawal',
      description: 'Treatment information • Cattle',
      category: 'Treatments',
      dateGroup: 'Yesterday',
      time: '2:15 PM',
      icon: Icons.medication_outlined,
    ),

    HistoryEntry(
      title: 'Loss of appetite',
      description: 'Symptom search • Goats',
      category: 'Symptoms',
      dateGroup: 'Earlier',
      time: 'Monday',
      icon: Icons.search,
    ),

    HistoryEntry(
      title: 'Cattle diseases',
      description: 'Disease information • Cattle',
      category: 'Diseases',
      dateGroup: 'Earlier',
      time: 'Sunday',
      icon: Icons.coronavirus_outlined,
    ),
  ];

  // Returns records matching the selected filter and search text.
  List<HistoryEntry> get _filteredEntries {
    return _entries.where((entry) {

      final matchesCategory =
          _selectedFilter == 'All' ||
          entry.category == _selectedFilter;

      final searchText =
          '${entry.title} ${entry.description} ${entry.category}'
              .toLowerCase();

      final matchesSearch =
          searchText.contains(_searchQuery.toLowerCase());

      return matchesCategory && matchesSearch;

    }).toList();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      // Top application bar.
      appBar: AppBar(
        title: const Text(
          'History',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF245C32),
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'Your recent activity',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              'Find and revisit information you explored.',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 20),

            // Search field.
            TextField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },

              decoration: InputDecoration(
                hintText: 'Search your history...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade100,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Category filters.
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,

              child: Row(
                children: _filters.map((filter) {

                  return Padding(
                    padding: const EdgeInsets.only(right: 8),

                    child: ChoiceChip(
                      label: Text(filter),

                      selected: _selectedFilter == filter,

                      selectedColor: const Color(0xFFE3F1E5),

                      labelStyle: TextStyle(
                        color: _selectedFilter == filter
                            ? const Color(0xFF245C32)
                            : Colors.black87,
                      ),

                      onSelected: (selected) {
                        setState(() {
                          _selectedFilter = filter;
                        });
                      },
                    ),
                  );

                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            // History records.
            Expanded(
              child: _buildHistoryList(),
            ),
          ],
        ),
      ),

      // Bottom navigation, matching the FarmVet design.
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,

        selectedItemColor: const Color(0xFF245C32),
        unselectedItemColor: Colors.grey,

        type: BottomNavigationBarType.fixed,

        onTap: (index) {
          if (index != 1) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('This section will be connected later.'),
              ),
            );
          }
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.medical_services_outlined),
            label: 'Vet Directory',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // Builds the list of history records.
  Widget _buildHistoryList() {

    if (_filteredEntries.isEmpty) {
      return const Center(
        child: Text('No matching history found.'),
      );
    }

    const groups = ['Today', 'Yesterday', 'Earlier'];

    return ListView(
      children: [

        for (final group in groups)

          if (_filteredEntries.any(
            (entry) => entry.dateGroup == group,
          )) ...[

            Padding(
              padding: const EdgeInsets.only(
                top: 8,
                bottom: 10,
              ),

              child: Text(
                group,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            ..._filteredEntries
                .where((entry) => entry.dateGroup == group)
                .map((entry) => _buildHistoryCard(entry)),
          ],
      ],
    );
  }

  // Builds an individual history card.
  Widget _buildHistoryCard(HistoryEntry entry) {

    return Card(
      elevation: 0,

      margin: const EdgeInsets.only(bottom: 10),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.grey.shade200),
      ),

      child: ListTile(

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 6,
        ),

        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE8F3E9),

          child: Icon(
            entry.icon,
            color: const Color(0xFF245C32),
          ),
        ),

        title: Text(
          entry.title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),

        subtitle: Text(
          '${entry.description}\n${entry.time}',
          style: const TextStyle(fontSize: 12),
        ),

        isThreeLine: true,

        trailing: const Icon(
          Icons.chevron_right,
          color: Colors.grey,
        ),

        onTap: () {
          _showEntryDetails(entry);
        },
      ),
    );
  }

  // Opens a temporary preview of a selected history record.
  void _showEntryDetails(HistoryEntry entry) {

    showModalBottomSheet(
      context: context,

      builder: (context) {

        return Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Text(
                entry.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(entry.description),

              const SizedBox(height: 10),

              Text('Category: ${entry.category}'),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
