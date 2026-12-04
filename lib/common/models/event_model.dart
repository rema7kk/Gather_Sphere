import 'package:cloud_firestore/cloud_firestore.dart';

class EventModel {
  String docId; // Identifier for the document in Firebase
  String title; // Required
  String description; // Required
  List<String> pictures; // List of pictures
  int desiredParticipanstNumber; // Required
  String city; // Required
  String neighbor; // Required
  DateTime startDate; // Required (format: YYYY-MM-DD)
  DateTime endDate; // Required (format: HH:MM)
  DateTime? createdAt; // Required (set automatically)
  String userId;

  EventModel({
    required this.title,
    required this.description,
    required this.city,
    required this.desiredParticipanstNumber,
    required this.startDate,
    required this.endDate,
    required this.neighbor,
    required this.userId,
    this.pictures = const [],
    this.docId = '',
    this.createdAt,
  });

  factory EventModel.fakeEvent() {
    return EventModel(
      title: "Mountain Hiking Adventure",
      description: "Explore breathtaking mountain trails with a guide.",
      city: 'Ryadh',
      desiredParticipanstNumber: 15,
      startDate: DateTime.now(),
      endDate: DateTime.now(),
      neighbor: "Rocky Mountains",
      userId: "",
      pictures: [
        "assets/images/logo.png",
      ],
    );
  }

  // Convert model to a map
  Map<String, dynamic> toMap() {
    return {
      'name': title,
      'description': description,
      'pictures': pictures,
      'city': city,
      'desiredParticipanstNumber': desiredParticipanstNumber,
      'startDate': startDate,
      'endDate': endDate,
      'neighbor': neighbor,
      'userId': userId,
      'createdAt': createdAt != null? Timestamp.fromDate(createdAt!) : null,
      if (docId.isNotEmpty) 'docId': docId,
    };
  }

  // Create a model instance from map
  factory EventModel.fromMap(Map<String, dynamic> data, String id) {
    return EventModel(
      title: data['name'] ?? '',
      description: data['description'] ?? '',
      pictures: List<String>.from(data['pictures'] ?? []),
      city: data['city'] ?? '',
      desiredParticipanstNumber: data['desiredParticipanstNumber']?.toInt() ?? 0,
      startDate: data['startDate']?.toDate() ?? DateTime.now(),
      endDate: data['endDate']?.toDate() ?? DateTime.now(),
      neighbor: data['neighbor'] ?? '',
      userId: data['userId'] ?? '',
      docId: id,
      createdAt: data['createdAt']?.toDate()
    );
  }
}

// Generate temporary sample data
  List<EventModel> temporaryExperiencesData = 
    [
      EventModel(
        title: "Sunset Boat Tour",
        description: "Enjoy a beautiful sunset on a private boat tour.",
        city: 'Ryadh',
        desiredParticipanstNumber: 10,
        startDate: DateTime.now(),
        endDate: DateTime.now(),
        neighbor: "Miami Beach",
        userId: "",
        pictures: [
          "https://example.com/photo1.jpg",
          "https://example.com/photo2.jpg",
        ],
      ),
      EventModel(
        title: "Wine Tasting Experience",
        description: "Taste the finest wines from local vineyards.",
        city: 'Ryadh',
        desiredParticipanstNumber: 20,
        startDate: DateTime.now(),
        endDate: DateTime.now(),
        neighbor: "Napa Valley",
        userId: "",
        pictures: [
          "https://example.com/photo3.jpg",
          "https://example.com/photo4.jpg",
        ],
      ),
      EventModel(
        title: "Mountain Hiking Adventure",
        description: "Explore breathtaking mountain trails with a guide.",
        city: 'Ryadh',
        desiredParticipanstNumber: 15,
        startDate: DateTime.now(),
        endDate: DateTime.now(),
        neighbor: "Rocky Mountains",
        userId: "",
        pictures: [
          "https://example.com/photo5.jpg",
          "https://example.com/photo6.jpg",
        ],
      ),
    ];
