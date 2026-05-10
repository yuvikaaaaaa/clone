// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'irrigation_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetIrrigationModelCollection on Isar {
  IsarCollection<IrrigationModel> get irrigationModels => this.collection();
}

const IrrigationModelSchema = CollectionSchema(
  name: r'IrrigationModel',
  id: 333511643301779923,
  properties: {
    r'endTime': PropertySchema(
      id: 0,
      name: r'endTime',
      type: IsarType.string,
    ),
    r'isAutoMode': PropertySchema(
      id: 1,
      name: r'isAutoMode',
      type: IsarType.bool,
    ),
    r'isWaterRunning': PropertySchema(
      id: 2,
      name: r'isWaterRunning',
      type: IsarType.bool,
    ),
    r'lastActivated': PropertySchema(
      id: 3,
      name: r'lastActivated',
      type: IsarType.dateTime,
    ),
    r'startTime': PropertySchema(
      id: 4,
      name: r'startTime',
      type: IsarType.string,
    ),
    r'waterFlowRate': PropertySchema(
      id: 5,
      name: r'waterFlowRate',
      type: IsarType.double,
    )
  },
  estimateSize: _irrigationModelEstimateSize,
  serialize: _irrigationModelSerialize,
  deserialize: _irrigationModelDeserialize,
  deserializeProp: _irrigationModelDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _irrigationModelGetId,
  getLinks: _irrigationModelGetLinks,
  attach: _irrigationModelAttach,
  version: '3.1.0+1',
);

int _irrigationModelEstimateSize(
  IrrigationModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.endTime.length * 3;
  bytesCount += 3 + object.startTime.length * 3;
  return bytesCount;
}

void _irrigationModelSerialize(
  IrrigationModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.endTime);
  writer.writeBool(offsets[1], object.isAutoMode);
  writer.writeBool(offsets[2], object.isWaterRunning);
  writer.writeDateTime(offsets[3], object.lastActivated);
  writer.writeString(offsets[4], object.startTime);
  writer.writeDouble(offsets[5], object.waterFlowRate);
}

IrrigationModel _irrigationModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = IrrigationModel(
    endTime: reader.readString(offsets[0]),
    isAutoMode: reader.readBool(offsets[1]),
    isWaterRunning: reader.readBool(offsets[2]),
    lastActivated: reader.readDateTime(offsets[3]),
    startTime: reader.readString(offsets[4]),
    waterFlowRate: reader.readDouble(offsets[5]),
  );
  object.id = id;
  return object;
}

P _irrigationModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readBool(offset)) as P;
    case 2:
      return (reader.readBool(offset)) as P;
    case 3:
      return (reader.readDateTime(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _irrigationModelGetId(IrrigationModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _irrigationModelGetLinks(IrrigationModel object) {
  return [];
}

void _irrigationModelAttach(
    IsarCollection<dynamic> col, Id id, IrrigationModel object) {
  object.id = id;
}

extension IrrigationModelQueryWhereSort
    on QueryBuilder<IrrigationModel, IrrigationModel, QWhere> {
  QueryBuilder<IrrigationModel, IrrigationModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension IrrigationModelQueryWhere
    on QueryBuilder<IrrigationModel, IrrigationModel, QWhereClause> {
  QueryBuilder<IrrigationModel, IrrigationModel, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterWhereClause>
      idNotEqualTo(Id id) {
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

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterWhereClause> idBetween(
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

extension IrrigationModelQueryFilter
    on QueryBuilder<IrrigationModel, IrrigationModel, QFilterCondition> {
  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      endTimeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'endTime',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      endTimeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'endTime',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      endTimeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'endTime',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      endTimeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'endTime',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      endTimeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'endTime',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      endTimeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'endTime',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      endTimeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'endTime',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      endTimeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'endTime',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      endTimeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'endTime',
        value: '',
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      endTimeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'endTime',
        value: '',
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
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

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      idLessThan(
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

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      idBetween(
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

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      isAutoModeEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isAutoMode',
        value: value,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      isWaterRunningEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isWaterRunning',
        value: value,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      lastActivatedEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastActivated',
        value: value,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      lastActivatedGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastActivated',
        value: value,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      lastActivatedLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastActivated',
        value: value,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      lastActivatedBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastActivated',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      startTimeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'startTime',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      startTimeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'startTime',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      startTimeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'startTime',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      startTimeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'startTime',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      startTimeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'startTime',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      startTimeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'startTime',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      startTimeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'startTime',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      startTimeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'startTime',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      startTimeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'startTime',
        value: '',
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      startTimeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'startTime',
        value: '',
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      waterFlowRateEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'waterFlowRate',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      waterFlowRateGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'waterFlowRate',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      waterFlowRateLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'waterFlowRate',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterFilterCondition>
      waterFlowRateBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'waterFlowRate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension IrrigationModelQueryObject
    on QueryBuilder<IrrigationModel, IrrigationModel, QFilterCondition> {}

extension IrrigationModelQueryLinks
    on QueryBuilder<IrrigationModel, IrrigationModel, QFilterCondition> {}

extension IrrigationModelQuerySortBy
    on QueryBuilder<IrrigationModel, IrrigationModel, QSortBy> {
  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy> sortByEndTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endTime', Sort.asc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      sortByEndTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endTime', Sort.desc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      sortByIsAutoMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAutoMode', Sort.asc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      sortByIsAutoModeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAutoMode', Sort.desc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      sortByIsWaterRunning() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isWaterRunning', Sort.asc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      sortByIsWaterRunningDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isWaterRunning', Sort.desc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      sortByLastActivated() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastActivated', Sort.asc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      sortByLastActivatedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastActivated', Sort.desc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      sortByStartTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.asc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      sortByStartTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.desc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      sortByWaterFlowRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterFlowRate', Sort.asc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      sortByWaterFlowRateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterFlowRate', Sort.desc);
    });
  }
}

extension IrrigationModelQuerySortThenBy
    on QueryBuilder<IrrigationModel, IrrigationModel, QSortThenBy> {
  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy> thenByEndTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endTime', Sort.asc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      thenByEndTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endTime', Sort.desc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      thenByIsAutoMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAutoMode', Sort.asc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      thenByIsAutoModeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAutoMode', Sort.desc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      thenByIsWaterRunning() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isWaterRunning', Sort.asc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      thenByIsWaterRunningDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isWaterRunning', Sort.desc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      thenByLastActivated() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastActivated', Sort.asc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      thenByLastActivatedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastActivated', Sort.desc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      thenByStartTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.asc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      thenByStartTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.desc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      thenByWaterFlowRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterFlowRate', Sort.asc);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QAfterSortBy>
      thenByWaterFlowRateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterFlowRate', Sort.desc);
    });
  }
}

extension IrrigationModelQueryWhereDistinct
    on QueryBuilder<IrrigationModel, IrrigationModel, QDistinct> {
  QueryBuilder<IrrigationModel, IrrigationModel, QDistinct> distinctByEndTime(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'endTime', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QDistinct>
      distinctByIsAutoMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isAutoMode');
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QDistinct>
      distinctByIsWaterRunning() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isWaterRunning');
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QDistinct>
      distinctByLastActivated() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastActivated');
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QDistinct> distinctByStartTime(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'startTime', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IrrigationModel, IrrigationModel, QDistinct>
      distinctByWaterFlowRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'waterFlowRate');
    });
  }
}

extension IrrigationModelQueryProperty
    on QueryBuilder<IrrigationModel, IrrigationModel, QQueryProperty> {
  QueryBuilder<IrrigationModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<IrrigationModel, String, QQueryOperations> endTimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'endTime');
    });
  }

  QueryBuilder<IrrigationModel, bool, QQueryOperations> isAutoModeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isAutoMode');
    });
  }

  QueryBuilder<IrrigationModel, bool, QQueryOperations>
      isWaterRunningProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isWaterRunning');
    });
  }

  QueryBuilder<IrrigationModel, DateTime, QQueryOperations>
      lastActivatedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastActivated');
    });
  }

  QueryBuilder<IrrigationModel, String, QQueryOperations> startTimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'startTime');
    });
  }

  QueryBuilder<IrrigationModel, double, QQueryOperations>
      waterFlowRateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'waterFlowRate');
    });
  }
}
