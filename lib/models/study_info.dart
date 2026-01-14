/// Model for study metadata (replaces hardcoded UI strings).
class StudyInfo {
  final String studyName;
  final String participantId;
  final DateTime enrollmentDate;
  final String appVersion;

  const StudyInfo({
    required this.studyName,
    required this.participantId,
    required this.enrollmentDate,
    this.appVersion = '1.0.0',
  });

  /// Formatted date for display
  String get formattedEnrollmentDate {
    const monthNames = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    final month = monthNames[enrollmentDate.month - 1];
    return '$month ${enrollmentDate.day}, ${enrollmentDate.year}';
  }

  /// Demo data for development
  static StudyInfo createDemo() {
    return StudyInfo(
      studyName: 'Health Monitoring Study',
      participantId: 'P-2024-0042',
      enrollmentDate: DateTime(2024, 1, 15),
    );
  }

  @override
  String toString() {
    return 'StudyInfo(study: $studyName, participant: $participantId)';
  }
}
