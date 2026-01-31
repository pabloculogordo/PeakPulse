class UserModel {
  final String id;
  final String email;
  final String? name;
  final String? avatarUrl;
  final String? subscriptionPlan; // 'free' or 'premium'
  final String? subscriptionStatus; // 'active', 'inactive', 'past_due'
  final String? stripeCustomerId;
  final DateTime? planExpiresAt;
  final Map<String, dynamic>? stats;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.email,
    this.name,
    this.avatarUrl,
    this.subscriptionPlan,
    this.subscriptionStatus,
    this.stripeCustomerId,
    this.planExpiresAt,
    this.stats,
    required this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      name: json['full_name'] ?? json['name'], // Handle both cases
      avatarUrl: json['avatar_url'],
      subscriptionPlan: json['subscription_plan'] ?? 'free',
      subscriptionStatus: json['subscription_status'] ?? 'active',
      stripeCustomerId: json['stripe_customer_id'],
      planExpiresAt: json['plan_expires_at'] != null
          ? DateTime.parse(json['plan_expires_at'])
          : null,
      stats: json['stats'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'full_name': name,
      'avatar_url': avatarUrl,
      'subscription_plan': subscriptionPlan,
      'subscription_status': subscriptionStatus,
      'stripe_customer_id': stripeCustomerId,
      'plan_expires_at': planExpiresAt?.toIso8601String(),
      'stats': stats,
      'created_at': createdAt.toIso8601String(),
    };
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? name,
    String? avatarUrl,
    String? subscriptionPlan,
    String? subscriptionStatus,
    String? stripeCustomerId,
    DateTime? planExpiresAt,
    Map<String, dynamic>? stats,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      subscriptionPlan: subscriptionPlan ?? this.subscriptionPlan,
      subscriptionStatus: subscriptionStatus ?? this.subscriptionStatus,
      stripeCustomerId: stripeCustomerId ?? this.stripeCustomerId,
      planExpiresAt: planExpiresAt ?? this.planExpiresAt,
      stats: stats ?? this.stats,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
