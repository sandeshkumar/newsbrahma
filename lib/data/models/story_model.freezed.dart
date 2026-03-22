// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'story_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StoryModel _$StoryModelFromJson(Map<String, dynamic> json) {
  return _StoryModel.fromJson(json);
}

/// @nodoc
mixin _$StoryModel {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String? get subtitle => throw _privateConstructorUsedError;
  String get slug => throw _privateConstructorUsedError;
  String get categoryId => throw _privateConstructorUsedError;
  String? get locationId => throw _privateConstructorUsedError;
  String get journalistId => throw _privateConstructorUsedError;
  String? get editorId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get rejectionNote => throw _privateConstructorUsedError;
  bool get isFeatured => throw _privateConstructorUsedError;
  String? get sourceUrl => throw _privateConstructorUsedError;
  String get coverImageUrl => throw _privateConstructorUsedError;
  int get viewCount => throw _privateConstructorUsedError;
  int get likeCount => throw _privateConstructorUsedError;
  int get shareCount => throw _privateConstructorUsedError;
  int get readingTimeSec => throw _privateConstructorUsedError;
  DateTime? get publishedAt => throw _privateConstructorUsedError;
  DateTime? get scheduledAt => throw _privateConstructorUsedError;
  Map<String, dynamic> get metadata => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this StoryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StoryModelCopyWith<StoryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoryModelCopyWith<$Res> {
  factory $StoryModelCopyWith(
    StoryModel value,
    $Res Function(StoryModel) then,
  ) = _$StoryModelCopyWithImpl<$Res, StoryModel>;
  @useResult
  $Res call({
    String id,
    String title,
    String? subtitle,
    String slug,
    String categoryId,
    String? locationId,
    String journalistId,
    String? editorId,
    String status,
    String? rejectionNote,
    bool isFeatured,
    String? sourceUrl,
    String coverImageUrl,
    int viewCount,
    int likeCount,
    int shareCount,
    int readingTimeSec,
    DateTime? publishedAt,
    DateTime? scheduledAt,
    Map<String, dynamic> metadata,
    DateTime? createdAt,
  });
}

/// @nodoc
class _$StoryModelCopyWithImpl<$Res, $Val extends StoryModel>
    implements $StoryModelCopyWith<$Res> {
  _$StoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? subtitle = freezed,
    Object? slug = null,
    Object? categoryId = null,
    Object? locationId = freezed,
    Object? journalistId = null,
    Object? editorId = freezed,
    Object? status = null,
    Object? rejectionNote = freezed,
    Object? isFeatured = null,
    Object? sourceUrl = freezed,
    Object? coverImageUrl = null,
    Object? viewCount = null,
    Object? likeCount = null,
    Object? shareCount = null,
    Object? readingTimeSec = null,
    Object? publishedAt = freezed,
    Object? scheduledAt = freezed,
    Object? metadata = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            subtitle: freezed == subtitle
                ? _value.subtitle
                : subtitle // ignore: cast_nullable_to_non_nullable
                      as String?,
            slug: null == slug
                ? _value.slug
                : slug // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryId: null == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String,
            locationId: freezed == locationId
                ? _value.locationId
                : locationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            journalistId: null == journalistId
                ? _value.journalistId
                : journalistId // ignore: cast_nullable_to_non_nullable
                      as String,
            editorId: freezed == editorId
                ? _value.editorId
                : editorId // ignore: cast_nullable_to_non_nullable
                      as String?,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            rejectionNote: freezed == rejectionNote
                ? _value.rejectionNote
                : rejectionNote // ignore: cast_nullable_to_non_nullable
                      as String?,
            isFeatured: null == isFeatured
                ? _value.isFeatured
                : isFeatured // ignore: cast_nullable_to_non_nullable
                      as bool,
            sourceUrl: freezed == sourceUrl
                ? _value.sourceUrl
                : sourceUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            coverImageUrl: null == coverImageUrl
                ? _value.coverImageUrl
                : coverImageUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            viewCount: null == viewCount
                ? _value.viewCount
                : viewCount // ignore: cast_nullable_to_non_nullable
                      as int,
            likeCount: null == likeCount
                ? _value.likeCount
                : likeCount // ignore: cast_nullable_to_non_nullable
                      as int,
            shareCount: null == shareCount
                ? _value.shareCount
                : shareCount // ignore: cast_nullable_to_non_nullable
                      as int,
            readingTimeSec: null == readingTimeSec
                ? _value.readingTimeSec
                : readingTimeSec // ignore: cast_nullable_to_non_nullable
                      as int,
            publishedAt: freezed == publishedAt
                ? _value.publishedAt
                : publishedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            scheduledAt: freezed == scheduledAt
                ? _value.scheduledAt
                : scheduledAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            metadata: null == metadata
                ? _value.metadata
                : metadata // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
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
abstract class _$$StoryModelImplCopyWith<$Res>
    implements $StoryModelCopyWith<$Res> {
  factory _$$StoryModelImplCopyWith(
    _$StoryModelImpl value,
    $Res Function(_$StoryModelImpl) then,
  ) = __$$StoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String? subtitle,
    String slug,
    String categoryId,
    String? locationId,
    String journalistId,
    String? editorId,
    String status,
    String? rejectionNote,
    bool isFeatured,
    String? sourceUrl,
    String coverImageUrl,
    int viewCount,
    int likeCount,
    int shareCount,
    int readingTimeSec,
    DateTime? publishedAt,
    DateTime? scheduledAt,
    Map<String, dynamic> metadata,
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$StoryModelImplCopyWithImpl<$Res>
    extends _$StoryModelCopyWithImpl<$Res, _$StoryModelImpl>
    implements _$$StoryModelImplCopyWith<$Res> {
  __$$StoryModelImplCopyWithImpl(
    _$StoryModelImpl _value,
    $Res Function(_$StoryModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? subtitle = freezed,
    Object? slug = null,
    Object? categoryId = null,
    Object? locationId = freezed,
    Object? journalistId = null,
    Object? editorId = freezed,
    Object? status = null,
    Object? rejectionNote = freezed,
    Object? isFeatured = null,
    Object? sourceUrl = freezed,
    Object? coverImageUrl = null,
    Object? viewCount = null,
    Object? likeCount = null,
    Object? shareCount = null,
    Object? readingTimeSec = null,
    Object? publishedAt = freezed,
    Object? scheduledAt = freezed,
    Object? metadata = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$StoryModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        subtitle: freezed == subtitle
            ? _value.subtitle
            : subtitle // ignore: cast_nullable_to_non_nullable
                  as String?,
        slug: null == slug
            ? _value.slug
            : slug // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryId: null == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String,
        locationId: freezed == locationId
            ? _value.locationId
            : locationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        journalistId: null == journalistId
            ? _value.journalistId
            : journalistId // ignore: cast_nullable_to_non_nullable
                  as String,
        editorId: freezed == editorId
            ? _value.editorId
            : editorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        rejectionNote: freezed == rejectionNote
            ? _value.rejectionNote
            : rejectionNote // ignore: cast_nullable_to_non_nullable
                  as String?,
        isFeatured: null == isFeatured
            ? _value.isFeatured
            : isFeatured // ignore: cast_nullable_to_non_nullable
                  as bool,
        sourceUrl: freezed == sourceUrl
            ? _value.sourceUrl
            : sourceUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        coverImageUrl: null == coverImageUrl
            ? _value.coverImageUrl
            : coverImageUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        viewCount: null == viewCount
            ? _value.viewCount
            : viewCount // ignore: cast_nullable_to_non_nullable
                  as int,
        likeCount: null == likeCount
            ? _value.likeCount
            : likeCount // ignore: cast_nullable_to_non_nullable
                  as int,
        shareCount: null == shareCount
            ? _value.shareCount
            : shareCount // ignore: cast_nullable_to_non_nullable
                  as int,
        readingTimeSec: null == readingTimeSec
            ? _value.readingTimeSec
            : readingTimeSec // ignore: cast_nullable_to_non_nullable
                  as int,
        publishedAt: freezed == publishedAt
            ? _value.publishedAt
            : publishedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        scheduledAt: freezed == scheduledAt
            ? _value.scheduledAt
            : scheduledAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        metadata: null == metadata
            ? _value._metadata
            : metadata // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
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
class _$StoryModelImpl implements _StoryModel {
  const _$StoryModelImpl({
    required this.id,
    required this.title,
    this.subtitle,
    required this.slug,
    required this.categoryId,
    this.locationId,
    required this.journalistId,
    this.editorId,
    this.status = 'published',
    this.rejectionNote,
    this.isFeatured = false,
    this.sourceUrl,
    required this.coverImageUrl,
    this.viewCount = 0,
    this.likeCount = 0,
    this.shareCount = 0,
    this.readingTimeSec = 180,
    this.publishedAt,
    this.scheduledAt,
    final Map<String, dynamic> metadata = const {},
    this.createdAt,
  }) : _metadata = metadata;

  factory _$StoryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoryModelImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String? subtitle;
  @override
  final String slug;
  @override
  final String categoryId;
  @override
  final String? locationId;
  @override
  final String journalistId;
  @override
  final String? editorId;
  @override
  @JsonKey()
  final String status;
  @override
  final String? rejectionNote;
  @override
  @JsonKey()
  final bool isFeatured;
  @override
  final String? sourceUrl;
  @override
  final String coverImageUrl;
  @override
  @JsonKey()
  final int viewCount;
  @override
  @JsonKey()
  final int likeCount;
  @override
  @JsonKey()
  final int shareCount;
  @override
  @JsonKey()
  final int readingTimeSec;
  @override
  final DateTime? publishedAt;
  @override
  final DateTime? scheduledAt;
  final Map<String, dynamic> _metadata;
  @override
  @JsonKey()
  Map<String, dynamic> get metadata {
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_metadata);
  }

  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'StoryModel(id: $id, title: $title, subtitle: $subtitle, slug: $slug, categoryId: $categoryId, locationId: $locationId, journalistId: $journalistId, editorId: $editorId, status: $status, rejectionNote: $rejectionNote, isFeatured: $isFeatured, sourceUrl: $sourceUrl, coverImageUrl: $coverImageUrl, viewCount: $viewCount, likeCount: $likeCount, shareCount: $shareCount, readingTimeSec: $readingTimeSec, publishedAt: $publishedAt, scheduledAt: $scheduledAt, metadata: $metadata, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.subtitle, subtitle) ||
                other.subtitle == subtitle) &&
            (identical(other.slug, slug) || other.slug == slug) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.journalistId, journalistId) ||
                other.journalistId == journalistId) &&
            (identical(other.editorId, editorId) ||
                other.editorId == editorId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.rejectionNote, rejectionNote) ||
                other.rejectionNote == rejectionNote) &&
            (identical(other.isFeatured, isFeatured) ||
                other.isFeatured == isFeatured) &&
            (identical(other.sourceUrl, sourceUrl) ||
                other.sourceUrl == sourceUrl) &&
            (identical(other.coverImageUrl, coverImageUrl) ||
                other.coverImageUrl == coverImageUrl) &&
            (identical(other.viewCount, viewCount) ||
                other.viewCount == viewCount) &&
            (identical(other.likeCount, likeCount) ||
                other.likeCount == likeCount) &&
            (identical(other.shareCount, shareCount) ||
                other.shareCount == shareCount) &&
            (identical(other.readingTimeSec, readingTimeSec) ||
                other.readingTimeSec == readingTimeSec) &&
            (identical(other.publishedAt, publishedAt) ||
                other.publishedAt == publishedAt) &&
            (identical(other.scheduledAt, scheduledAt) ||
                other.scheduledAt == scheduledAt) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    title,
    subtitle,
    slug,
    categoryId,
    locationId,
    journalistId,
    editorId,
    status,
    rejectionNote,
    isFeatured,
    sourceUrl,
    coverImageUrl,
    viewCount,
    likeCount,
    shareCount,
    readingTimeSec,
    publishedAt,
    scheduledAt,
    const DeepCollectionEquality().hash(_metadata),
    createdAt,
  ]);

  /// Create a copy of StoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StoryModelImplCopyWith<_$StoryModelImpl> get copyWith =>
      __$$StoryModelImplCopyWithImpl<_$StoryModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StoryModelImplToJson(this);
  }
}

abstract class _StoryModel implements StoryModel {
  const factory _StoryModel({
    required final String id,
    required final String title,
    final String? subtitle,
    required final String slug,
    required final String categoryId,
    final String? locationId,
    required final String journalistId,
    final String? editorId,
    final String status,
    final String? rejectionNote,
    final bool isFeatured,
    final String? sourceUrl,
    required final String coverImageUrl,
    final int viewCount,
    final int likeCount,
    final int shareCount,
    final int readingTimeSec,
    final DateTime? publishedAt,
    final DateTime? scheduledAt,
    final Map<String, dynamic> metadata,
    final DateTime? createdAt,
  }) = _$StoryModelImpl;

  factory _StoryModel.fromJson(Map<String, dynamic> json) =
      _$StoryModelImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String? get subtitle;
  @override
  String get slug;
  @override
  String get categoryId;
  @override
  String? get locationId;
  @override
  String get journalistId;
  @override
  String? get editorId;
  @override
  String get status;
  @override
  String? get rejectionNote;
  @override
  bool get isFeatured;
  @override
  String? get sourceUrl;
  @override
  String get coverImageUrl;
  @override
  int get viewCount;
  @override
  int get likeCount;
  @override
  int get shareCount;
  @override
  int get readingTimeSec;
  @override
  DateTime? get publishedAt;
  @override
  DateTime? get scheduledAt;
  @override
  Map<String, dynamic> get metadata;
  @override
  DateTime? get createdAt;

  /// Create a copy of StoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoryModelImplCopyWith<_$StoryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
