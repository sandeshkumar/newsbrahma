import 'package:freezed_annotation/freezed_annotation.dart';

part 'story_model.freezed.dart';
part 'story_model.g.dart';

@freezed
class StoryModel with _$StoryModel {
  const factory StoryModel({
    required String id,
    required String title,
    String? subtitle,
    required String slug,
    required String categoryId,
    String? locationId,
    required String journalistId,
    String? editorId,
    @Default('published') String status,
    String? rejectionNote,
    @Default(false) bool isFeatured,
    String? sourceUrl,
    required String coverImageUrl,
    @Default(0) int viewCount,
    @Default(0) int likeCount,
    @Default(0) int shareCount,
    @Default(180) int readingTimeSec,
    DateTime? publishedAt,
    DateTime? scheduledAt,
    @Default({}) Map<String, dynamic> metadata,
    DateTime? createdAt,
  }) = _StoryModel;

  factory StoryModel.fromJson(Map<String, dynamic> json) =>
      _$StoryModelFromJson(json);
}
