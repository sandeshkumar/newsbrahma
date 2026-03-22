import 'package:freezed_annotation/freezed_annotation.dart';

part 'slide_model.freezed.dart';
part 'slide_model.g.dart';

@freezed
class SlideModel with _$SlideModel {
  const factory SlideModel({
    required String id,
    required String storyId,
    required int position,
    required String content,
    String? imageUrl,
    @Default({}) Map<String, dynamic> imageVariants,
    @Default(false) bool isPremium,
    DateTime? createdAt,
  }) = _SlideModel;

  factory SlideModel.fromJson(Map<String, dynamic> json) =>
      _$SlideModelFromJson(json);
}
