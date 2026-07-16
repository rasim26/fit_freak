// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'excercise_catalog_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ExerciseCatalogEntryImpl _$$ExerciseCatalogEntryImplFromJson(
  Map<String, dynamic> json,
) => _$ExerciseCatalogEntryImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  category: json['category'] as String,
  equipment: json['equipment'] as String,
  primaryMuscles: (json['primaryMuscles'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  secondaryMuscles: (json['secondaryMuscles'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$$ExerciseCatalogEntryImplToJson(
  _$ExerciseCatalogEntryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'category': instance.category,
  'equipment': instance.equipment,
  'primaryMuscles': instance.primaryMuscles,
  'secondaryMuscles': instance.secondaryMuscles,
};
