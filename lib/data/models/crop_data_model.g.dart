// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crop_data_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCropDataModelCollection on Isar {
  IsarCollection<CropDataModel> get cropDataModels => this.collection();
}

const CropDataModelSchema = CollectionSchema(
  name: r'CropDataModel',
  id: -659146546187572604,
  properties: {
    r'cropName': PropertySchema(
      id: 0,
      name: r'cropName',
      type: IsarType.string,
    ),
    r'fertilizers': PropertySchema(
      id: 1,
      name: r'fertilizers',
      type: IsarType.string,
    ),
    r'icon': PropertySchema(
      id: 2,
      name: r'icon',
      type: IsarType.string,
    ),
    r'season': PropertySchema(
      id: 3,
      name: r'season',
      type: IsarType.string,
    ),
    r'selectedDate': PropertySchema(
      id: 4,
      name: r'selectedDate',
      type: IsarType.dateTime,
    ),
    r'soilType': PropertySchema(
      id: 5,
      name: r'soilType',
      type: IsarType.string,
    ),
    r'tips': PropertySchema(
      id: 6,
      name: r'tips',
      type: IsarType.string,
    ),
    r'waterNeeds': PropertySchema(
      id: 7,
      name: r'waterNeeds',
      type: IsarType.string,
    )
  },
  estimateSize: _cropDataModelEstimateSize,
  serialize: _cropDataModelSerialize,
  deserialize: _cropDataModelDeserialize,
  deserializeProp: _cropDataModelDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _cropDataModelGetId,
  getLinks: _cropDataModelGetLinks,
  attach: _cropDataModelAttach,
  version: '3.1.0+1',
);

int _cropDataModelEstimateSize(
  CropDataModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.cropName.length * 3;
  bytesCount += 3 + object.fertilizers.length * 3;
  bytesCount += 3 + object.icon.length * 3;
  bytesCount += 3 + object.season.length * 3;
  bytesCount += 3 + object.soilType.length * 3;
  bytesCount += 3 + object.tips.length * 3;
  bytesCount += 3 + object.waterNeeds.length * 3;
  return bytesCount;
}

void _cropDataModelSerialize(
  CropDataModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.cropName);
  writer.writeString(offsets[1], object.fertilizers);
  writer.writeString(offsets[2], object.icon);
  writer.writeString(offsets[3], object.season);
  writer.writeDateTime(offsets[4], object.selectedDate);
  writer.writeString(offsets[5], object.soilType);
  writer.writeString(offsets[6], object.tips);
  writer.writeString(offsets[7], object.waterNeeds);
}

CropDataModel _cropDataModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CropDataModel(
    cropName: reader.readString(offsets[0]),
    fertilizers: reader.readString(offsets[1]),
    icon: reader.readString(offsets[2]),
    season: reader.readString(offsets[3]),
    selectedDate: reader.readDateTime(offsets[4]),
    soilType: reader.readString(offsets[5]),
    tips: reader.readString(offsets[6]),
    waterNeeds: reader.readString(offsets[7]),
  );
  object.id = id;
  return object;
}

P _cropDataModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readDateTime(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _cropDataModelGetId(CropDataModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _cropDataModelGetLinks(CropDataModel object) {
  return [];
}

void _cropDataModelAttach(
    IsarCollection<dynamic> col, Id id, CropDataModel object) {
  object.id = id;
}

extension CropDataModelQueryWhereSort
    on QueryBuilder<CropDataModel, CropDataModel, QWhere> {
  QueryBuilder<CropDataModel, CropDataModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CropDataModelQueryWhere
    on QueryBuilder<CropDataModel, CropDataModel, QWhereClause> {
  QueryBuilder<CropDataModel, CropDataModel, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterWhereClause> idNotEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension CropDataModelQueryFilter
    on QueryBuilder<CropDataModel, CropDataModel, QFilterCondition> {
  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      cropNameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cropName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      cropNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cropName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      cropNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cropName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      cropNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cropName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      cropNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'cropName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      cropNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'cropName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      cropNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'cropName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      cropNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'cropName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      cropNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cropName',
        value: '',
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      cropNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'cropName',
        value: '',
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      fertilizersEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fertilizers',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      fertilizersGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fertilizers',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      fertilizersLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fertilizers',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      fertilizersBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fertilizers',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      fertilizersStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'fertilizers',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      fertilizersEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'fertilizers',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      fertilizersContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'fertilizers',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      fertilizersMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'fertilizers',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      fertilizersIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fertilizers',
        value: '',
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      fertilizersIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'fertilizers',
        value: '',
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition> iconEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'icon',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      iconGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'icon',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      iconLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'icon',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition> iconBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'icon',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      iconStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'icon',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      iconEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'icon',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      iconContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'icon',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition> iconMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'icon',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      iconIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'icon',
        value: '',
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      iconIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'icon',
        value: '',
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      seasonEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'season',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      seasonGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'season',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      seasonLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'season',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      seasonBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'season',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      seasonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'season',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      seasonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'season',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      seasonContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'season',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      seasonMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'season',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      seasonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'season',
        value: '',
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      seasonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'season',
        value: '',
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      selectedDateEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'selectedDate',
        value: value,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      selectedDateGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'selectedDate',
        value: value,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      selectedDateLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'selectedDate',
        value: value,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      selectedDateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'selectedDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      soilTypeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'soilType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      soilTypeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'soilType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      soilTypeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'soilType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      soilTypeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'soilType',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      soilTypeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'soilType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      soilTypeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'soilType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      soilTypeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'soilType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      soilTypeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'soilType',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      soilTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'soilType',
        value: '',
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      soilTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'soilType',
        value: '',
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition> tipsEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tips',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      tipsGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'tips',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      tipsLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'tips',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition> tipsBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'tips',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      tipsStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'tips',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      tipsEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'tips',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      tipsContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'tips',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition> tipsMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'tips',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      tipsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tips',
        value: '',
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      tipsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'tips',
        value: '',
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      waterNeedsEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'waterNeeds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      waterNeedsGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'waterNeeds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      waterNeedsLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'waterNeeds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      waterNeedsBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'waterNeeds',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      waterNeedsStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'waterNeeds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      waterNeedsEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'waterNeeds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      waterNeedsContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'waterNeeds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      waterNeedsMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'waterNeeds',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      waterNeedsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'waterNeeds',
        value: '',
      ));
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterFilterCondition>
      waterNeedsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'waterNeeds',
        value: '',
      ));
    });
  }
}

extension CropDataModelQueryObject
    on QueryBuilder<CropDataModel, CropDataModel, QFilterCondition> {}

extension CropDataModelQueryLinks
    on QueryBuilder<CropDataModel, CropDataModel, QFilterCondition> {}

extension CropDataModelQuerySortBy
    on QueryBuilder<CropDataModel, CropDataModel, QSortBy> {
  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> sortByCropName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cropName', Sort.asc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy>
      sortByCropNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cropName', Sort.desc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> sortByFertilizers() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fertilizers', Sort.asc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy>
      sortByFertilizersDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fertilizers', Sort.desc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> sortByIcon() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'icon', Sort.asc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> sortByIconDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'icon', Sort.desc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> sortBySeason() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'season', Sort.asc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> sortBySeasonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'season', Sort.desc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy>
      sortBySelectedDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'selectedDate', Sort.asc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy>
      sortBySelectedDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'selectedDate', Sort.desc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> sortBySoilType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'soilType', Sort.asc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy>
      sortBySoilTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'soilType', Sort.desc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> sortByTips() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tips', Sort.asc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> sortByTipsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tips', Sort.desc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> sortByWaterNeeds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterNeeds', Sort.asc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy>
      sortByWaterNeedsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterNeeds', Sort.desc);
    });
  }
}

extension CropDataModelQuerySortThenBy
    on QueryBuilder<CropDataModel, CropDataModel, QSortThenBy> {
  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> thenByCropName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cropName', Sort.asc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy>
      thenByCropNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cropName', Sort.desc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> thenByFertilizers() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fertilizers', Sort.asc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy>
      thenByFertilizersDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fertilizers', Sort.desc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> thenByIcon() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'icon', Sort.asc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> thenByIconDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'icon', Sort.desc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> thenBySeason() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'season', Sort.asc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> thenBySeasonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'season', Sort.desc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy>
      thenBySelectedDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'selectedDate', Sort.asc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy>
      thenBySelectedDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'selectedDate', Sort.desc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> thenBySoilType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'soilType', Sort.asc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy>
      thenBySoilTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'soilType', Sort.desc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> thenByTips() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tips', Sort.asc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> thenByTipsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tips', Sort.desc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy> thenByWaterNeeds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterNeeds', Sort.asc);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QAfterSortBy>
      thenByWaterNeedsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterNeeds', Sort.desc);
    });
  }
}

extension CropDataModelQueryWhereDistinct
    on QueryBuilder<CropDataModel, CropDataModel, QDistinct> {
  QueryBuilder<CropDataModel, CropDataModel, QDistinct> distinctByCropName(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cropName', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QDistinct> distinctByFertilizers(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fertilizers', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QDistinct> distinctByIcon(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'icon', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QDistinct> distinctBySeason(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'season', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QDistinct>
      distinctBySelectedDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'selectedDate');
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QDistinct> distinctBySoilType(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'soilType', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QDistinct> distinctByTips(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tips', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CropDataModel, CropDataModel, QDistinct> distinctByWaterNeeds(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'waterNeeds', caseSensitive: caseSensitive);
    });
  }
}

extension CropDataModelQueryProperty
    on QueryBuilder<CropDataModel, CropDataModel, QQueryProperty> {
  QueryBuilder<CropDataModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<CropDataModel, String, QQueryOperations> cropNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cropName');
    });
  }

  QueryBuilder<CropDataModel, String, QQueryOperations> fertilizersProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fertilizers');
    });
  }

  QueryBuilder<CropDataModel, String, QQueryOperations> iconProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'icon');
    });
  }

  QueryBuilder<CropDataModel, String, QQueryOperations> seasonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'season');
    });
  }

  QueryBuilder<CropDataModel, DateTime, QQueryOperations>
      selectedDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'selectedDate');
    });
  }

  QueryBuilder<CropDataModel, String, QQueryOperations> soilTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'soilType');
    });
  }

  QueryBuilder<CropDataModel, String, QQueryOperations> tipsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tips');
    });
  }

  QueryBuilder<CropDataModel, String, QQueryOperations> waterNeedsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'waterNeeds');
    });
  }
}
