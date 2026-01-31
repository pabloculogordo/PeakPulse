class SessionModel {
  final String id;
  final String title;
  final String description;
  final String instructor;
  final String instructorImage;
  final String category;
  final int durationMinutes;
  final String difficulty;
  final DateTime scheduledAt;
  final bool isLive;
  final String? thumbnailUrl;
  final int participants;

  SessionModel({
    required this.id,
    required this.title,
    required this.description,
    required this.instructor,
    required this.instructorImage,
    required this.category,
    required this.durationMinutes,
    required this.difficulty,
    required this.scheduledAt,
    required this.isLive,
    this.thumbnailUrl,
    this.participants = 0,
  });

  factory SessionModel.fromJson(Map<String, dynamic> json) {
    return SessionModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      instructor: json['instructor'] ?? '',
      instructorImage: json['instructor_image'] ?? '',
      category: json['category'] ?? '',
      durationMinutes: json['duration_minutes'] ?? 30,
      difficulty: json['difficulty'] ?? 'Medio',
      scheduledAt: json['scheduled_at'] != null 
          ? DateTime.parse(json['scheduled_at']) 
          : DateTime.now(),
      isLive: json['is_live'] ?? false,
      thumbnailUrl: json['thumbnail_url'],
      participants: json['participants'] ?? 0,
    );
  }

  // Demo sessions
  static List<SessionModel> get demoSessions => [
    SessionModel(
      id: '1',
      title: 'HIIT Explosivo',
      description: 'Sesión de alta intensidad para quemar grasa y mejorar resistencia cardiovascular.',
      instructor: 'María García',
      instructorImage: 'https://i.pravatar.cc/150?img=1',
      category: 'Cardio',
      durationMinutes: 45,
      difficulty: 'Alto',
      scheduledAt: DateTime.now().add(const Duration(hours: 2)),
      isLive: true,
      participants: 24,
    ),
    SessionModel(
      id: '2',
      title: 'Yoga Restaurativo',
      description: 'Clase de yoga enfocada en relajación y flexibilidad profunda.',
      instructor: 'Carlos Mendoza',
      instructorImage: 'https://i.pravatar.cc/150?img=3',
      category: 'Yoga',
      durationMinutes: 60,
      difficulty: 'Bajo',
      scheduledAt: DateTime.now().add(const Duration(hours: 4)),
      isLive: false,
      participants: 18,
    ),
    SessionModel(
      id: '3',
      title: 'Fuerza Total',
      description: 'Entrenamiento completo de fuerza con pesas para todo el cuerpo.',
      instructor: 'Ana Rodríguez',
      instructorImage: 'https://i.pravatar.cc/150?img=5',
      category: 'Fuerza',
      durationMinutes: 50,
      difficulty: 'Medio',
      scheduledAt: DateTime.now().add(const Duration(days: 1)),
      isLive: true,
      participants: 32,
    ),
    SessionModel(
      id: '4',
      title: 'Spinning Extremo',
      description: 'Clase de ciclismo indoor con música energética y retos de resistencia.',
      instructor: 'Pedro Sánchez',
      instructorImage: 'https://i.pravatar.cc/150?img=8',
      category: 'Cardio',
      durationMinutes: 45,
      difficulty: 'Alto',
      scheduledAt: DateTime.now().add(const Duration(days: 1, hours: 3)),
      isLive: true,
      participants: 20,
    ),
  ];
}
