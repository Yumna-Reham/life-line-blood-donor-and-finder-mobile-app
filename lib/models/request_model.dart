class EmergencyRequest {
  final String patientName;
  final String bloodGroup;
  final String hospital;
  final String city;
  final DateTime requestedAt;
  final String status;

  EmergencyRequest({
    required this.patientName,
    required this.bloodGroup,
    required this.hospital,
    required this.city,
    DateTime? requestedAt,
    this.status = 'pending',
  }) : requestedAt = requestedAt ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'patientName': patientName,
      'bloodGroup': bloodGroup,
      'hospital': hospital,
      'city': city,
      'requestedAt': requestedAt.toIso8601String(),
      'status': status,
    };
  }
}
