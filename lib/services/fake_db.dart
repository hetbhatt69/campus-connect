class FakeDB {
  static int attendance = 75;

  static List<Map<String, dynamic>> marks = [
    {"subject": "Math", "marks": 85},
    {"subject": "DSA", "marks": 90},
  ];

  static List<String> timetable = [
    "Math - 9:00 AM",
    "DSA - 11:00 AM",
  ];

  static List<String> circulars = [
    "Holiday on Monday",
    "Exam schedule released",
  ];
}