import '../models/notification_model.dart';

class MockNotifications {
  MockNotifications._();

  static final all = <NotificationModel>[
    NotificationModel(
      id: 'notif-1',
      userId: 'user-1',
      title: 'Trending Now',
      body: 'Sabyasachi\'s latest collection is the most read story today!',
      type: 'trending',
      actionUrl: '/story/story-3',
      createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
    NotificationModel(
      id: 'notif-2',
      userId: 'user-1',
      title: 'New in Hotels',
      body: 'Discover The Oberoi Udaivilas — a palace hotel experience like no other.',
      type: 'new_story',
      actionUrl: '/story/story-1',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    NotificationModel(
      id: 'notif-3',
      userId: 'user-1',
      title: 'Comment Reply',
      body: 'Vikram Singh replied to your comment on "Hidden Beaches of Goa"',
      type: 'comment',
      actionUrl: '/story/story-5',
      isRead: true,
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    NotificationModel(
      id: 'notif-4',
      userId: 'user-1',
      title: 'Your Premium Subscription',
      body: 'Your annual subscription renews in 7 days. Enjoy unlimited access!',
      type: 'subscription',
      isRead: true,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    NotificationModel(
      id: 'notif-5',
      userId: 'user-1',
      title: 'Weekly Digest',
      body: 'Top 5 stories you might have missed this week in Travel & Food.',
      type: 'digest',
      actionUrl: '/home',
      isRead: true,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    NotificationModel(
      id: 'notif-6',
      userId: 'user-1',
      title: 'New in Fashion',
      body: 'Sustainable Fashion: India\'s Eco-Conscious Designers — just published!',
      type: 'new_story',
      actionUrl: '/story/story-10',
      isRead: true,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];
}
