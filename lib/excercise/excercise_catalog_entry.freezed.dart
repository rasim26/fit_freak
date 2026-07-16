// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'excercise_catalog_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ExerciseCatalogEntry _$ExerciseCatalogEntryFromJson(Map<String, dynamic> json) {
  return _ExerciseCatalogEntry.fromJson(json);
}

/// @nodoc
mixin _$ExerciseCatalogEntry {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get category =>
      throw _privateConstructorUsedError; // e.g. "strength", "cardio", "stretching"
  String get equipment =>
      throw _privateConstructorUsedError; // e.g. "barbell", "dumbbell", "none"
  List<String> get primaryMuscles => throw _privateConstructorUsedError;
  List<String> get secondaryMuscles => throw _privateConstructorUsedError;

  /// Serializes this ExerciseCatalogEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExerciseCatalogEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExerciseCatalogEntryCopyWith<ExerciseCatalogEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExerciseCatalogEntryCopyWith<$Res> {
  factory $ExerciseCatalogEntryCopyWith(
    ExerciseCatalogEntry value,
    $Res Function(ExerciseCatalogEntry) then,
  ) = _$ExerciseCatalogEntryCopyWithImpl<$Res, ExerciseCatalogEntry>;
  @useResult
  $Res call({
    String id,
    String name,
    String category,
    String equipment,
    List<String> primaryMuscles,
    List<String> secondaryMuscles,
  });
}

/// @nodoc
class _$ExerciseCatalogEntryCopyWithImpl<
  $Res,
  $Val extends ExerciseCatalogEntry
>
    implements $ExerciseCatalogEntryCopyWith<$Res> {
  _$ExerciseCatalogEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExerciseCatalogEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? category = null,
    Object? equipment = null,
    Object? primaryMuscles = null,
    Object? secondaryMuscles = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            equipment: null == equipment
                ? _value.equipment
                : equipment // ignore: cast_nullable_to_non_nullable
                      as String,
            primaryMuscles: null == primaryMuscles
                ? _value.primaryMuscles
                : primaryMuscles // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            secondaryMuscles: null == secondaryMuscles
                ? _value.secondaryMuscles
                : secondaryMuscles // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExerciseCatalogEntryImplCopyWith<$Res>
    implements $ExerciseCatalogEntryCopyWith<$Res> {
  factory _$$ExerciseCatalogEntryImplCopyWith(
    _$ExerciseCatalogEntryImpl value,
    $Res Function(_$ExerciseCatalogEntryImpl) then,
  ) = __$$ExerciseCatalogEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String category,
    String equipment,
    List<String> primaryMuscles,
    List<String> secondaryMuscles,
  });
}

/// @nodoc
class __$$ExerciseCatalogEntryImplCopyWithImpl<$Res>
    extends _$ExerciseCatalogEntryCopyWithImpl<$Res, _$ExerciseCatalogEntryImpl>
    implements _$$ExerciseCatalogEntryImplCopyWith<$Res> {
  __$$ExerciseCatalogEntryImplCopyWithImpl(
    _$ExerciseCatalogEntryImpl _value,
    $Res Function(_$ExerciseCatalogEntryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExerciseCatalogEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? category = null,
    Object? equipment = null,
    Object? primaryMuscles = null,
    Object? secondaryMuscles = null,
  }) {
    return _then(
      _$ExerciseCatalogEntryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        equipment: null == equipment
            ? _value.equipment
            : equipment // ignore: cast_nullable_to_non_nullable
                  as String,
        primaryMuscles: null == primaryMuscles
            ? _value._primaryMuscles
            : primaryMuscles // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        secondaryMuscles: null == secondaryMuscles
            ? _value._secondaryMuscles
            : secondaryMuscles // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExerciseCatalogEntryImpl implements _ExerciseCatalogEntry {
  const _$ExerciseCatalogEntryImpl({
    required this.id,
    required this.name,
    required this.category,
    required this.equipment,
    required final List<String> primaryMuscles,
    required final List<String> secondaryMuscles,
  }) : _primaryMuscles = primaryMuscles,
       _secondaryMuscles = secondaryMuscles;

  factory _$ExerciseCatalogEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExerciseCatalogEntryImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String category;
  // e.g. "strength", "cardio", "stretching"
  @override
  final String equipment;
  // e.g. "barbell", "dumbbell", "none"
  final List<String> _primaryMuscles;
  // e.g. "barbell", "dumbbell", "none"
  @override
  List<String> get primaryMuscles {
    if (_primaryMuscles is EqualUnmodifiableListView) return _primaryMuscles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_primaryMuscles);
  }

  final List<String> _secondaryMuscles;
  @override
  List<String> get secondaryMuscles {
    if (_secondaryMuscles is EqualUnmodifiableListView)
      return _secondaryMuscles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_secondaryMuscles);
  }

  @override
  String toString() {
    return 'ExerciseCatalogEntry(id: $id, name: $name, category: $category, equipment: $equipment, primaryMuscles: $primaryMuscles, secondaryMuscles: $secondaryMuscles)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExerciseCatalogEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.equipment, equipment) ||
                other.equipment == equipment) &&
            const DeepCollectionEquality().equals(
              other._primaryMuscles,
              _primaryMuscles,
            ) &&
            const DeepCollectionEquality().equals(
              other._secondaryMuscles,
              _secondaryMuscles,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    category,
    equipment,
    const DeepCollectionEquality().hash(_primaryMuscles),
    const DeepCollectionEquality().hash(_secondaryMuscles),
  );

  /// Create a copy of ExerciseCatalogEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExerciseCatalogEntryImplCopyWith<_$ExerciseCatalogEntryImpl>
  get copyWith =>
      __$$ExerciseCatalogEntryImplCopyWithImpl<_$ExerciseCatalogEntryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ExerciseCatalogEntryImplToJson(this);
  }
}

abstract class _ExerciseCatalogEntry implements ExerciseCatalogEntry {
  const factory _ExerciseCatalogEntry({
    required final String id,
    required final String name,
    required final String category,
    required final String equipment,
    required final List<String> primaryMuscles,
    required final List<String> secondaryMuscles,
  }) = _$ExerciseCatalogEntryImpl;

  factory _ExerciseCatalogEntry.fromJson(Map<String, dynamic> json) =
      _$ExerciseCatalogEntryImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get category; // e.g. "strength", "cardio", "stretching"
  @override
  String get equipment; // e.g. "barbell", "dumbbell", "none"
  @override
  List<String> get primaryMuscles;
  @override
  List<String> get secondaryMuscles;

  /// Create a copy of ExerciseCatalogEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExerciseCatalogEntryImplCopyWith<_$ExerciseCatalogEntryImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ExerciseMatch {
  String get rawInput => throw _privateConstructorUsedError;
  ExerciseCatalogEntry get entry => throw _privateConstructorUsedError;
  double get confidence => throw _privateConstructorUsedError;

  /// Create a copy of ExerciseMatch
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExerciseMatchCopyWith<ExerciseMatch> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExerciseMatchCopyWith<$Res> {
  factory $ExerciseMatchCopyWith(
    ExerciseMatch value,
    $Res Function(ExerciseMatch) then,
  ) = _$ExerciseMatchCopyWithImpl<$Res, ExerciseMatch>;
  @useResult
  $Res call({String rawInput, ExerciseCatalogEntry entry, double confidence});

  $ExerciseCatalogEntryCopyWith<$Res> get entry;
}

/// @nodoc
class _$ExerciseMatchCopyWithImpl<$Res, $Val extends ExerciseMatch>
    implements $ExerciseMatchCopyWith<$Res> {
  _$ExerciseMatchCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExerciseMatch
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rawInput = null,
    Object? entry = null,
    Object? confidence = null,
  }) {
    return _then(
      _value.copyWith(
            rawInput: null == rawInput
                ? _value.rawInput
                : rawInput // ignore: cast_nullable_to_non_nullable
                      as String,
            entry: null == entry
                ? _value.entry
                : entry // ignore: cast_nullable_to_non_nullable
                      as ExerciseCatalogEntry,
            confidence: null == confidence
                ? _value.confidence
                : confidence // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }

  /// Create a copy of ExerciseMatch
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ExerciseCatalogEntryCopyWith<$Res> get entry {
    return $ExerciseCatalogEntryCopyWith<$Res>(_value.entry, (value) {
      return _then(_value.copyWith(entry: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ExerciseMatchImplCopyWith<$Res>
    implements $ExerciseMatchCopyWith<$Res> {
  factory _$$ExerciseMatchImplCopyWith(
    _$ExerciseMatchImpl value,
    $Res Function(_$ExerciseMatchImpl) then,
  ) = __$$ExerciseMatchImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String rawInput, ExerciseCatalogEntry entry, double confidence});

  @override
  $ExerciseCatalogEntryCopyWith<$Res> get entry;
}

/// @nodoc
class __$$ExerciseMatchImplCopyWithImpl<$Res>
    extends _$ExerciseMatchCopyWithImpl<$Res, _$ExerciseMatchImpl>
    implements _$$ExerciseMatchImplCopyWith<$Res> {
  __$$ExerciseMatchImplCopyWithImpl(
    _$ExerciseMatchImpl _value,
    $Res Function(_$ExerciseMatchImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExerciseMatch
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rawInput = null,
    Object? entry = null,
    Object? confidence = null,
  }) {
    return _then(
      _$ExerciseMatchImpl(
        rawInput: null == rawInput
            ? _value.rawInput
            : rawInput // ignore: cast_nullable_to_non_nullable
                  as String,
        entry: null == entry
            ? _value.entry
            : entry // ignore: cast_nullable_to_non_nullable
                  as ExerciseCatalogEntry,
        confidence: null == confidence
            ? _value.confidence
            : confidence // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc

class _$ExerciseMatchImpl implements _ExerciseMatch {
  const _$ExerciseMatchImpl({
    required this.rawInput,
    required this.entry,
    required this.confidence,
  });

  @override
  final String rawInput;
  @override
  final ExerciseCatalogEntry entry;
  @override
  final double confidence;

  @override
  String toString() {
    return 'ExerciseMatch(rawInput: $rawInput, entry: $entry, confidence: $confidence)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExerciseMatchImpl &&
            (identical(other.rawInput, rawInput) ||
                other.rawInput == rawInput) &&
            (identical(other.entry, entry) || other.entry == entry) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence));
  }

  @override
  int get hashCode => Object.hash(runtimeType, rawInput, entry, confidence);

  /// Create a copy of ExerciseMatch
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExerciseMatchImplCopyWith<_$ExerciseMatchImpl> get copyWith =>
      __$$ExerciseMatchImplCopyWithImpl<_$ExerciseMatchImpl>(this, _$identity);
}

abstract class _ExerciseMatch implements ExerciseMatch {
  const factory _ExerciseMatch({
    required final String rawInput,
    required final ExerciseCatalogEntry entry,
    required final double confidence,
  }) = _$ExerciseMatchImpl;

  @override
  String get rawInput;
  @override
  ExerciseCatalogEntry get entry;
  @override
  double get confidence;

  /// Create a copy of ExerciseMatch
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExerciseMatchImplCopyWith<_$ExerciseMatchImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
