import 'package:flutter/material.dart';

import '../../widgets/custom_button.dart';
import '../donor/donor_list_screen.dart';

class SearchFilterScreen extends StatefulWidget {
  const SearchFilterScreen({super.key});

  @override
  State<SearchFilterScreen> createState() => _SearchFilterScreenState();
}

class _SearchFilterScreenState extends State<SearchFilterScreen> {
  final List<String> bloodGroups = ['A+', 'B+', 'O+', 'AB+'];
  final List<String> cities = ['Lahore', 'Karachi', 'Islamabad'];
  String? selectedBlood;
  String? selectedCity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search Filters')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Find the right donor',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Select blood group and city to see matching donors.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 30),
            const Text(
              'Blood Group',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: selectedBlood,
              items: bloodGroups.map((group) {
                return DropdownMenuItem<String>(
                  value: group,
                  child: Text(group),
                );
              }).toList(),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
              hint: const Text('Select blood group'),
              onChanged: (value) {
                setState(() {
                  selectedBlood = value;
                });
              },
            ),
            const SizedBox(height: 24),
            const Text('City', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: selectedCity,
              items: cities.map((city) {
                return DropdownMenuItem<String>(value: city, child: Text(city));
              }).toList(),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
              hint: const Text('Select city'),
              onChanged: (value) {
                setState(() {
                  selectedCity = value;
                });
              },
            ),
            const SizedBox(height: 36),
            CustomButton(
              text: 'Search Donors',
              onPressed: selectedBlood == null || selectedCity == null
                  ? null
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DonorListScreen(
                            bloodGroup: selectedBlood,
                            city: selectedCity,
                          ),
                        ),
                      );
                    },
            ),
          ],
        ),
      ),
    );
  }
}
