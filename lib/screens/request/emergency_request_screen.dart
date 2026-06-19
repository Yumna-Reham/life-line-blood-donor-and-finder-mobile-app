import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../models/request_model.dart';
import '../../services/firestore_service.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class EmergencyRequestScreen extends StatefulWidget {
  const EmergencyRequestScreen({super.key});

  @override
  State<EmergencyRequestScreen> createState() => _EmergencyRequestScreenState();
}

class _EmergencyRequestScreenState extends State<EmergencyRequestScreen> {
  final patientController = TextEditingController();
  final bloodController = TextEditingController();
  final hospitalController = TextEditingController();
  final cityController = TextEditingController();
  final FirestoreService _firestoreService = FirestoreService();
  bool _isSubmitting = false;

  @override
  void dispose() {
    patientController.dispose();
    bloodController.dispose();
    hospitalController.dispose();
    cityController.dispose();
    super.dispose();
  }

  Future<void> _submitRequest() async {
    final patientName = patientController.text.trim();
    final bloodGroup = bloodController.text.trim();
    final hospital = hospitalController.text.trim();
    final city = cityController.text.trim();

    if (patientName.isEmpty ||
        bloodGroup.isEmpty ||
        hospital.isEmpty ||
        city.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields before submitting.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      final request = EmergencyRequest(
        patientName: patientName,
        bloodGroup: bloodGroup,
        hospital: hospital,
        city: city,
      );

      await _firestoreService.addEmergencyRequest(request);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Request submitted successfully!'),
          backgroundColor: AppColors.primaryColor,
        ),
      );

      patientController.clear();
      bloodController.clear();
      hospitalController.clear();
      cityController.clear();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to submit request: $error'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Request')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: ListView(
          children: [
            const SizedBox(height: 16),
            const Text(
              'Emergency Blood Request',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Share the patient details below and we will notify donors in your area.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 32),
            CustomTextField(
              controller: patientController,
              hintText: 'Patient Name',
            ),
            const SizedBox(height: 20),
            CustomTextField(
              controller: bloodController,
              hintText: 'Blood Group',
            ),
            const SizedBox(height: 20),
            CustomTextField(
              controller: hospitalController,
              hintText: 'Hospital / Location',
            ),
            const SizedBox(height: 20),
            CustomTextField(controller: cityController, hintText: 'City'),
            const SizedBox(height: 32),
            CustomButton(
              text: _isSubmitting ? 'Submitting...' : 'Submit Request',
              onPressed: _isSubmitting ? null : _submitRequest,
            ),
            const SizedBox(height: 20),
            const Text(
              'Tips: Use a valid blood group, hospital name and city so donors can act quickly.',
              style: TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
