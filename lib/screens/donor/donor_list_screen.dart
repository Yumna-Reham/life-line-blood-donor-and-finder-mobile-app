import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../services/firestore_service.dart';
import '../../widgets/donor_card.dart';
import 'donor_detail_screen.dart';

class DonorListScreen extends StatelessWidget {
  final String? bloodGroup;
  final String? city;

  const DonorListScreen({super.key, this.bloodGroup, this.city});

  @override
  Widget build(BuildContext context) {
    final firestoreService = FirestoreService();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          bloodGroup != null && city != null
              ? 'Donors • $bloodGroup, $city'
              : 'Donor List',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: firestoreService.streamDonors(
            bloodGroup: bloodGroup,
            city: city,
          ),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }
            final allDocs = snapshot.data?.docs ?? [];
            final selectedCity = city?.trim().toLowerCase();
            final docs = (selectedCity != null && selectedCity.isNotEmpty)
                ? allDocs.where((doc) {
                    final donorCity = doc.data()['city']?.toString() ?? '';
                    return donorCity.trim().toLowerCase() == selectedCity;
                  }).toList()
                : allDocs;
            if (docs.isEmpty) {
              return const Center(
                child: Text('No donors found for the selected filters.'),
              );
            }
            return ListView.builder(
              itemCount: docs.length,
              itemBuilder: (context, index) {
                final doc = docs[index];
                final donor = doc.data();
                return DonorCard(
                  name: donor['name'] ?? 'Unknown',
                  blood: donor['bloodGroup'] ?? 'N/A',
                  city: donor['city'] ?? 'Unknown',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DonorDetailScreen(
                          name: donor['name'] ?? 'Unknown',
                          bloodGroup: donor['bloodGroup'] ?? 'N/A',
                          city: donor['city'] ?? 'Unknown',
                          phone: donor['phone'] ?? 'N/A',
                          email: donor['email'] ?? 'Not available',
                        ),
                      ),
                    );
                  },
                  onCall: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Calling ${donor['phone'] ?? 'donor'}...',
                        ),
                      ),
                    );
                  },
                  onDelete: () async {
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text('Delete donor'),
                          content: const Text(
                            'Are you sure you want to delete this donor?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text('Delete'),
                            ),
                          ],
                        );
                      },
                    );
                    if (confirmed == true) {
                      await firestoreService.deleteDonor(doc.id);
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Donor deleted successfully.'),
                        ),
                      );
                    }
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
