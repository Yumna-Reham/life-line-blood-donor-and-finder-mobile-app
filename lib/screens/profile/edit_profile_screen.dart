import 'package:flutter/material.dart';

import '../../services/firestore_service.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class EditProfileScreen extends StatefulWidget {
  final String userId;
  final String currentName;
  final String currentBloodGroup;
  final String currentCity;
  final String? currentPhone;

  const EditProfileScreen({
    super.key,
    required this.userId,
    required this.currentName,
    required this.currentBloodGroup,
    required this.currentCity,
    this.currentPhone,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final FirestoreService _firestoreService = FirestoreService();
  final nameController = TextEditingController();
  final bloodGroupController = TextEditingController();
  final cityController = TextEditingController();
  final phoneController = TextEditingController();
  bool _isUpdating = false;

  @override
  void initState() {
    super.initState();
    nameController.text = widget.currentName;
    bloodGroupController.text = widget.currentBloodGroup;
    cityController.text = widget.currentCity;
    phoneController.text = widget.currentPhone ?? '';
  }

  @override
  void dispose() {
    cityController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  Future<void> _updateProfile() async {
    final name = nameController.text.trim();
    final bloodGroup = bloodGroupController.text.trim();
    final city = cityController.text.trim();
    final phone = phoneController.text.trim();

    if (name.isEmpty || bloodGroup.isEmpty || city.isEmpty || phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields.')),
      );
      return;
    }

    setState(() {
      _isUpdating = true;
    });

    try {
      await Future.wait([
        _firestoreService.updateDonorProfile(widget.userId, {
          'name': name,
          'bloodGroup': bloodGroup,
          'city': city,
          'citySearch': city.trim().toLowerCase(),
          'phone': phone,
        }),
        _firestoreService.updateUserProfile(widget.userId, {
          'name': name,
          'bloodGroup': bloodGroup,
          'city': city,
          'citySearch': city.trim().toLowerCase(),
          'phone': phone,
        }),
      ]);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated successfully.')),
      );
      Navigator.pop(context);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Update failed: $error')));
    } finally {
      if (mounted) {
        setState(() {
          _isUpdating = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomTextField(
              controller: nameController,
              hintText: 'Full Name',
              prefixIcon: Icons.person,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: bloodGroupController,
              hintText: 'Blood Group',
              prefixIcon: Icons.bloodtype,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: cityController,
              hintText: 'City',
              prefixIcon: Icons.location_city,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: phoneController,
              hintText: 'Phone',
              prefixIcon: Icons.phone,
            ),
            const SizedBox(height: 32),
            CustomButton(
              text: _isUpdating ? 'Updating...' : 'Save Changes',
              onPressed: _isUpdating ? null : _updateProfile,
            ),
          ],
        ),
      ),
    );
  }
}
