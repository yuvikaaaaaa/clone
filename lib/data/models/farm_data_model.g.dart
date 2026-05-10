// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'farm_data_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetFarmDataModelCollection on Isar {
  IsarCollection<FarmDataModel> get farmDataModels => this.collection();
}

const FarmDataModelSchema = CollectionSchema(
  name: r'FarmDataModel',
  id: 5060908738262793729,
  properties: {
    r'fieldStatus': PropertySchema(
      id: 0,
      name: r'fieldStatus',
      type: IsarType.string,
    ),
    r'humidity': PropertySchema(
      id: 1,
      name: r'humidity',
      type: IsarType.long,
    ),
    r'lastUpdated': PropertySchema(
      id: 2,
      name: r'lastUpdated',
      type: IsarType.string,
    ),
    r'soilMoisture': PropertySchema(
      id: 3,
      name: r'soilMoisture',
      type: IsarType.double,
    ),
    r'temperature': PropertySchema(
      id: 4,
      name: r'temperature',
      type: IsarType.double,
    ),
    r'timestamp': PropertySchema(
      id: 5,
      name: r'timestamp',
      type: IsarType.dateTime,
    ),
    r'waterTankLevel': PropertySchema(
      id: 6,
      name: r'waterTankLevel',
      type: IsarType.double,
    ),
    r'waterTankLiters': PropertySchema(
      id: 7,
      name: r'waterTankLiters',
      type: IsarType.long,
    ),
    r'weatherCondition': PropertySchema(
      id: 8,
      name: r'weatherCondition',
      type: IsarType.string,
    ),
    r'windSpeed': PropertySchema(
      id: 9,
      name: r'windSpeed',
      type: IsarType.double,
    )
  },
  estimateSize: _farmDataModelEstimateSize,
  serialize: _farmDataModelSerialize,
  deserialize: _farmDataModelDeserialize,
  deserializeProp: _farmDataModelDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _farmDataModelGetId,
  getLinks: _farmDataModelGetLinks,
  attach: _farmDataModelAttach,
  version: '3.1.0+1',
);

int _farmDataModelEstimateSize(
  FarmDataModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.fieldStatus.length * 3;
  bytesCount += 3 + object.lastUpdated.length * 3;
  bytesCount += 3 + object.weatherCondition.length * 3;
  return bytesCount;
}

void _farmDataModelSerialize(
  FarmDataModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.fieldStatus);
  writer.writeLong(offsets[1], object.humidity);
  writer.writeString(offsets[2], object.lastUpdated);
  writer.writeDouble(offsets[3], object.soilMoisture);
  writer.writeDouble(offsets[4], object.temperature);
  writer.writeDateTime(offsets[5], object.timestamp);
  writer.writeDouble(offsets[6], object.waterTankLevel);
  writer.writeLong(offsets[7], object.waterTankLiters);
  writer.writeString(offsets[8], object.weatherCondition);
  writer.writeDouble(offsets[9], object.windSpeed);
}

FarmDataModel _farmDataModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = FarmDataModel(
    fieldStatus: reader.readString(offsets[0]),
    humidity: reader.readLong(offsets[1]),
    lastUpdated: reader.readString(offsets[2]),
    soilMoisture: reader.readDouble(offsets[3]),
    temperature: reader.readDouble(offsets[4]),
    timestamp: reader.readDateTime(offsets[5]),
    waterTankLevel: reader.readDouble(offsets[6]),
    waterTankLiters: reader.readLong(offsets[7]),
    weatherCondition: reader.readString(offsets[8]),
    windSpeed: reader.readDouble(offsets[9]),
  );
  object.id = id;
  return object;
}

P _farmDataModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readDouble(offset)) as P;
    case 4:
      return (reader.readDouble(offset)) as P;
    case 5:
      return (reader.readDateTime(offset)) as P;
    case 6:
      return (reader.readDouble(offset)) as P;
    case 7:
      return (reader.readLong(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _farmDataModelGetId(FarmDataModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _farmDataModelGetLinks(FarmDataModel object) {
  return [];
}

void _farmDataModelAttach(
    IsarCollection<dynamic> col, Id id, FarmDataModel object) {
  object.id = id;
}

extension FarmDataModelQueryWhereSort
    on QueryBuilder<FarmDataModel, FarmDataModel, QWhere> {
  QueryBuilder<FarmDataModel, FarmDataModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension FarmDataModelQueryWhere
    on QueryBuilder<FarmDataModel, FarmDataModel, QWhereClause> {
  QueryBuilder<FarmDataModel, FarmDataModel, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterWhereClause> idBetween(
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

extension FarmDataModelQueryFilter
    on QueryBuilder<FarmDataModel, FarmDataModel, QFilterCondition> {
  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      fieldStatusEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fieldStatus',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      fieldStatusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fieldStatus',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      fieldStatusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fieldStatus',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      fieldStatusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fieldStatus',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      fieldStatusStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'fieldStatus',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      fieldStatusEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'fieldStatus',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      fieldStatusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'fieldStatus',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      fieldStatusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'fieldStatus',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      fieldStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fieldStatus',
        value: '',
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      fieldStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'fieldStatus',
        value: '',
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      humidityEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'humidity',
        value: value,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      humidityGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'humidity',
        value: value,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      humidityLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'humidity',
        value: value,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      humidityBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'humidity',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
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

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition> idBetween(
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

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      lastUpdatedEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastUpdated',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      lastUpdatedGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastUpdated',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      lastUpdatedLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastUpdated',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      lastUpdatedBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastUpdated',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      lastUpdatedStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'lastUpdated',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      lastUpdatedEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'lastUpdated',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      lastUpdatedContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'lastUpdated',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      lastUpdatedMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'lastUpdated',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      lastUpdatedIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastUpdated',
        value: '',
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      lastUpdatedIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'lastUpdated',
        value: '',
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      soilMoistureEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'soilMoisture',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      soilMoistureGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'soilMoisture',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      soilMoistureLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'soilMoisture',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      soilMoistureBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'soilMoisture',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      temperatureEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'temperature',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      temperatureGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'temperature',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      temperatureLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'temperature',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      temperatureBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'temperature',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      timestampEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      timestampGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      timestampLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      timestampBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'timestamp',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      waterTankLevelEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'waterTankLevel',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      waterTankLevelGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'waterTankLevel',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      waterTankLevelLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'waterTankLevel',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      waterTankLevelBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'waterTankLevel',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      waterTankLitersEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'waterTankLiters',
        value: value,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      waterTankLitersGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'waterTankLiters',
        value: value,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      waterTankLitersLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'waterTankLiters',
        value: value,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      waterTankLitersBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'waterTankLiters',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      weatherConditionEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'weatherCondition',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      weatherConditionGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'weatherCondition',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      weatherConditionLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'weatherCondition',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      weatherConditionBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'weatherCondition',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      weatherConditionStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'weatherCondition',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      weatherConditionEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'weatherCondition',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      weatherConditionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'weatherCondition',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      weatherConditionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'weatherCondition',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      weatherConditionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'weatherCondition',
        value: '',
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      weatherConditionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'weatherCondition',
        value: '',
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      windSpeedEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'windSpeed',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      windSpeedGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'windSpeed',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      windSpeedLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'windSpeed',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterFilterCondition>
      windSpeedBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'windSpeed',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension FarmDataModelQueryObject
    on QueryBuilder<FarmDataModel, FarmDataModel, QFilterCondition> {}

extension FarmDataModelQueryLinks
    on QueryBuilder<FarmDataModel, FarmDataModel, QFilterCondition> {}

extension FarmDataModelQuerySortBy
    on QueryBuilder<FarmDataModel, FarmDataModel, QSortBy> {
  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy> sortByFieldStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fieldStatus', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      sortByFieldStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fieldStatus', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy> sortByHumidity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'humidity', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      sortByHumidityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'humidity', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy> sortByLastUpdated() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastUpdated', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      sortByLastUpdatedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastUpdated', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      sortBySoilMoisture() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'soilMoisture', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      sortBySoilMoistureDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'soilMoisture', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy> sortByTemperature() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'temperature', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      sortByTemperatureDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'temperature', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy> sortByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      sortByTimestampDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      sortByWaterTankLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterTankLevel', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      sortByWaterTankLevelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterTankLevel', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      sortByWaterTankLiters() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterTankLiters', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      sortByWaterTankLitersDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterTankLiters', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      sortByWeatherCondition() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weatherCondition', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      sortByWeatherConditionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weatherCondition', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy> sortByWindSpeed() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'windSpeed', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      sortByWindSpeedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'windSpeed', Sort.desc);
    });
  }
}

extension FarmDataModelQuerySortThenBy
    on QueryBuilder<FarmDataModel, FarmDataModel, QSortThenBy> {
  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy> thenByFieldStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fieldStatus', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      thenByFieldStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fieldStatus', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy> thenByHumidity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'humidity', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      thenByHumidityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'humidity', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy> thenByLastUpdated() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastUpdated', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      thenByLastUpdatedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastUpdated', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      thenBySoilMoisture() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'soilMoisture', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      thenBySoilMoistureDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'soilMoisture', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy> thenByTemperature() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'temperature', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      thenByTemperatureDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'temperature', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy> thenByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      thenByTimestampDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      thenByWaterTankLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterTankLevel', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      thenByWaterTankLevelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterTankLevel', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      thenByWaterTankLiters() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterTankLiters', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      thenByWaterTankLitersDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterTankLiters', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      thenByWeatherCondition() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weatherCondition', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      thenByWeatherConditionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weatherCondition', Sort.desc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy> thenByWindSpeed() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'windSpeed', Sort.asc);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QAfterSortBy>
      thenByWindSpeedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'windSpeed', Sort.desc);
    });
  }
}

extension FarmDataModelQueryWhereDistinct
    on QueryBuilder<FarmDataModel, FarmDataModel, QDistinct> {
  QueryBuilder<FarmDataModel, FarmDataModel, QDistinct> distinctByFieldStatus(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fieldStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QDistinct> distinctByHumidity() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'humidity');
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QDistinct> distinctByLastUpdated(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastUpdated', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QDistinct>
      distinctBySoilMoisture() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'soilMoisture');
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QDistinct>
      distinctByTemperature() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'temperature');
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QDistinct> distinctByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'timestamp');
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QDistinct>
      distinctByWaterTankLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'waterTankLevel');
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QDistinct>
      distinctByWaterTankLiters() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'waterTankLiters');
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QDistinct>
      distinctByWeatherCondition({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'weatherCondition',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<FarmDataModel, FarmDataModel, QDistinct> distinctByWindSpeed() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'windSpeed');
    });
  }
}

extension FarmDataModelQueryProperty
    on QueryBuilder<FarmDataModel, FarmDataModel, QQueryProperty> {
  QueryBuilder<FarmDataModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<FarmDataModel, String, QQueryOperations> fieldStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fieldStatus');
    });
  }

  QueryBuilder<FarmDataModel, int, QQueryOperations> humidityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'humidity');
    });
  }

  QueryBuilder<FarmDataModel, String, QQueryOperations> lastUpdatedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastUpdated');
    });
  }

  QueryBuilder<FarmDataModel, double, QQueryOperations> soilMoistureProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'soilMoisture');
    });
  }

  QueryBuilder<FarmDataModel, double, QQueryOperations> temperatureProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'temperature');
    });
  }

  QueryBuilder<FarmDataModel, DateTime, QQueryOperations> timestampProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'timestamp');
    });
  }

  QueryBuilder<FarmDataModel, double, QQueryOperations>
      waterTankLevelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'waterTankLevel');
    });
  }

  QueryBuilder<FarmDataModel, int, QQueryOperations> waterTankLitersProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'waterTankLiters');
    });
  }

  QueryBuilder<FarmDataModel, String, QQueryOperations>
      weatherConditionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'weatherCondition');
    });
  }

  QueryBuilder<FarmDataModel, double, QQueryOperations> windSpeedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'windSpeed');
    });
  }
}
