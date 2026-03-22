import '../../domain/repositories/notification_repository.dart';
import '../../data/models/notification_model.dart';
import '../mock/mock_notifications.dart';

class MockNotificationRepository implements NotificationRepository {
  late final List<NotificationModel> _notifications =
      List.from(MockNotifications.all);

  @override
  Future<List<NotificationModel>> getNotifications(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _notifications.where((n) => n.userId == userId).toList();
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    final index = _notifications.indexWhere((n) => n.id == notificationId);
    if (index >= 0) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
    }
  }

  @override
  Future<void> markAllAsRead(String userId) async {
    for (int i = 0; i < _notifications.length; i++) {
      if (_notifications[i].userId == userId) {
        _notifications[i] = _notifications[i].copyWith(isRead: true);
      }
    }
  }

  @override
  Future<int> getUnreadCount(String userId) async {
    return _notifications
        .where((n) => n.userId == userId && !n.isRead)
        .length;
  }
}
