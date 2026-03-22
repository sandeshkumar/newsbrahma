import '../models/user_model.dart';
import 'mock_images.dart';

class MockUsers {
  MockUsers._();

  static final currentUser = UserModel(
    id: 'user-1',
    name: 'Sandesh',
    email: 'sandesh@example.com',
    phone: '+919876543210',
    avatarUrl: MockImages.avatars[0],
    role: 'user',
    isPremium: true,
    premiumExpiresAt: DateTime.now().add(const Duration(days: 30)),
    createdAt: DateTime.now().subtract(const Duration(days: 90)),
  );

  static final guestUser = UserModel(
    id: 'guest',
    name: 'Guest',
    role: 'user',
    createdAt: DateTime.now(),
  );

  static final journalists = [
    UserModel(
      id: 'journalist-1',
      name: 'Priya Sharma',
      email: 'priya@newsbrahma.com',
      avatarUrl: MockImages.avatars[1],
      role: 'journalist',
      createdAt: DateTime.now().subtract(const Duration(days: 180)),
    ),
    UserModel(
      id: 'journalist-2',
      name: 'Arjun Mehta',
      email: 'arjun@newsbrahma.com',
      avatarUrl: MockImages.avatars[2],
      role: 'journalist',
      createdAt: DateTime.now().subtract(const Duration(days: 150)),
    ),
    UserModel(
      id: 'journalist-3',
      name: 'Kavita Reddy',
      email: 'kavita@newsbrahma.com',
      avatarUrl: MockImages.avatars[3],
      role: 'journalist',
      createdAt: DateTime.now().subtract(const Duration(days: 120)),
    ),
  ];
}
