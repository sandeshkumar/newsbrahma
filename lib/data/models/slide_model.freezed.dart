// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'slide_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SlideModel _$SlideModelFromJson(Map<String, dynamic> json) {
  return _SlideModel.fromJson(json);
}

/// @nodoc
mixin _$SlideModel {
  String get id => throw _privateConstructorUsedError;
  String get storyId => throw _privateConstructorUsedError;
  int get position => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  Map<String, dynamic> get imageVariants => throw _privateConstructorUsedError;
  bool get isPremium => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this SlideModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SlideModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SlideModelCopyWith<SlideModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SlideModelCopyWith<$Res> {
  factory $SlideModelCopyWith(
    SlideModel value,
    $Res Function(SlideModel) then,
  ) = _$SlideModelCopyWithImpl<$Res, SlideModel>;
  @useResult
  $Res call({
    String id,
    String storyId,
    int position,
    String content,
    String? imageUrl,
    Map<String, dynamic> imageVariants,
    bool isPremium,
    DateTime? createdAt,
  });
}

/// @nodoc
class _$SlideModelCopyWithImpl<$Res, $Val extends SlideModel>
    implements $SlideModelCopyWith<$Res> {
  _$SlideModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SlideModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? storyId = null,
    Object? position = null,
    Object? content = null,
    Object? imageUrl = freezed,
    Object? imageVariants = null,
    Object? isPremium = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            storyId: null == storyId
                ? _value.storyId
                : storyId // ignore: cast_nullable_to_non_nullable
                      as String,
            position: null == position
                ? _value.position
                : position // ignore: cast_nullable_to_non_nullable
                      as int,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
            imageUrl: freezed == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            imageVariants: null == imageVariants
                ? _value.imageVariants
                : imageVariants // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            isPremium: null == isPremium
                ? _value.isPremium
                : isPremium // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SlideModelImplCopyWith<$Res>
    implements $SlideModelCopyWith<$Res> {
  factory _$$SlideModelImplCopyWith(
    _$SlideModelImpl value,
    $Res Function(_$SlideModelImpl) then,
  ) = __$$SlideModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String storyId,
    int position,
    String content,
    String? imageUrl,
    Map<String, dynamic> imageVariants,
    bool isPremium,
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$SlideModelImplCopyWithImpl<$Res>
    extends _$SlideModelCopyWithImpl<$Res, _$SlideModelImpl>
    implements _$$SlideModelImplCopyWith<$Res> {
  __$$SlideModelImplCopyWithImpl(
    _$SlideModelImpl _value,
    $Res Function(_$SlideModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SlideModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? storyId = null,
    Object? position = null,
    Object? content = null,
    Object? imageUrl = freezed,
    Object? imageVariants = null,
    Object? isPremium = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$SlideModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        storyId: null == storyId
            ? _value.storyId
            : storyId // ignore: cast_nullable_to_non_nullable
                  as String,
        position: null == position
            ? _value.position
            : position // ignore: cast_nullable_to_non_nullable
                  as int,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        imageUrl: freezed == imageUrl
            ? _value.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        imageVariants: null == imageVariants
            ? _value._imageVariants
            : imageVariants // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        isPremium: null == isPremium
            ? _value.isPremium
            : isPremium // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SlideModelImpl implements _SlideModel {
  const _$SlideModelImpl({
    required this.id,
    required this.storyId,
    required this.position,
    required this.content,
    this.imageUrl,
    final Map<String, dynamic> imageVariants = const {},
    this.isPremium = false,
    this.createdAt,
  }) : _imageVariants = imageVariants;

  factory _$SlideModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SlideModelImplFromJson(json);

  @override
  final String id;
  @override
  final String storyId;
  @override
  final int position;
  @override
  final String content;
  @override
  final String? imageUrl;
  final Map<String, dynamic> _imageVariants;
  @override
  @JsonKey()
  Map<String, dynamic> get imageVariants {
    if (_imageVariants is EqualUnmodifiableMapView) return _imageVariants;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_imageVariants);
  }

  @override
  @JsonKey()
  final bool isPremium;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'SlideModel(id: $id, storyId: $storyId, position: $position, content: $content, imageUrl: $imageUrl, imageVariants: $imageVariants, isPremium: $isPremium, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SlideModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.storyId, storyId) || other.storyId == storyId) &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            const DeepCollectionEquality().equals(
              other._imageVariants,
              _imageVariants,
            ) &&
            (identical(other.isPremium, isPremium) ||
                other.isPremium == isPremium) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    storyId,
    position,
    content,
    imageUrl,
    const DeepCollectionEquality().hash(_imageVariants),
    isPremium,
    createdAt,
  );

  /// Create a copy of SlideModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SlideModelImplCopyWith<_$SlideModelImpl> get copyWith =>
      __$$SlideModelImplCopyWithImpl<_$SlideModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SlideModelImplToJson(this);
  }
}

abstract class _SlideModel implements SlideModel {
  const factory _SlideModel({
    required final String id,
    required final String storyId,
    required final int position,
    required final String content,
    final String? imageUrl,
    final Map<String, dynamic> imageVariants,
    final bool isPremium,
    final DateTime? createdAt,
  }) = _$SlideModelImpl;

  factory _SlideModel.fromJson(Map<String, dynamic> json) =
      _$SlideModelImpl.fromJson;

  @override
  String get id;
  @override
  String get storyId;
  @override
  int get position;
  @override
  String get content;
  @override
  String? get imageUrl;
  @override
  Map<String, dynamic> get imageVariants;
  @override
  bool get isPremium;
  @override
  DateTime? get createdAt;

  /// Create a copy of SlideModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SlideModelImplCopyWith<_$SlideModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
