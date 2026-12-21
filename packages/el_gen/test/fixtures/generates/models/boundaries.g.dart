// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../models/boundaries.dart';

// **************************************************************************
// _ModelGenerator
// **************************************************************************

mixin _$NumericCopyModel {
  NumericCopyModel copyWith({
    Object? value = $absent,
    Object? optional = $absent,
  }) {
    final $self = this as NumericCopyModel;
    return NumericCopyModel(
      value: identical(value, $absent)
          ? $self.value
          : (value! as num).toDouble(),
      optional: identical(optional, $absent)
          ? $self.optional
          : (optional as num?)?.toDouble(),
    );
  }
}

mixin _$BoundaryModel implements ElMergeModel<BoundaryModel> {
  static const BoundaryModel defaultModel = BoundaryModel(
    value: "It's \\ready\n\$value",
    labels: ["It's \\ready\n\$value"],
    mapping: {"user's\\key\$id\n下一行": "It's \\ready\n\$value"},
    statuses: [],
  );

  static BoundaryModel fromJson(Map<String, dynamic>? json) {
    if (json == null) return defaultModel;
    return BoundaryModel(
      value:
          $ElGenUtil.readString(
            json,
            "user's\\key\$id\n下一行",
            "user's\\key\$id\n下一行",
          ) ??
          "It's \\ready\n\$value",
      labels:
          $ElGenUtil.readList<String>(json, "labels", null, "labels") ??
          ["It's \\ready\n\$value"],
      mapping:
          $ElGenUtil.readMap<String>(json, "mapping", null, "mapping") ??
          {"user's\\key\$id\n下一行": "It's \\ready\n\$value"},
      status:
          $ElGenUtil.readWithSerializer<BoundaryStatus>(
            json,
            "status",
            (const ElEnumSerialize(BoundaryStatus.values)),
            "status",
          ) ??
          BoundaryStatus.ready,
      duration:
          $ElGenUtil.readWithSerializer<Duration>(
            json,
            "duration",
            (const serializers.DurationUnits.units(scale: 10)),
            "duration",
          ) ??
          Duration.zero,
      statuses:
          $ElGenUtil.readListWithSerializer<BoundaryStatus?>(
            json,
            "statuses",
            (const ElEnumSerialize(BoundaryStatus.values)),
            "statuses",
          ) ??
          [],
    );
  }

  Map<String, dynamic> _toJsonBoundaryModel() {
    final $self = this as BoundaryModel;
    return {
      "user's\\key\$id\n下一行": $self.value,
      "labels": $self.labels,
      "mapping": $self.mapping,
      "status": (const ElEnumSerialize(BoundaryStatus.values))
          .serialize($self.status),
      "duration": (const serializers.DurationUnits.units(scale: 10))
          .serialize($self.duration),
      "statuses": $self.statuses
          .map(
            (e) => (const ElEnumSerialize(BoundaryStatus.values)).serialize(e),
          )
          .toList(),
    };
  }

  BoundaryModel copyWith({
    Object? value = $absent,
    Object? labels = $absent,
    Object? mapping = $absent,
    Object? status = $absent,
    Object? duration = $absent,
    Object? statuses = $absent,
  }) {
    final $self = this as BoundaryModel;
    return BoundaryModel(
      value: identical(value, $absent) ? $self.value : value! as String,
      labels: identical(labels, $absent)
          ? $self.labels
          : labels! as List<String>,
      mapping: identical(mapping, $absent)
          ? $self.mapping
          : mapping! as Map<String, String>,
      status: identical(status, $absent)
          ? $self.status
          : status! as BoundaryStatus,
      duration: identical(duration, $absent)
          ? $self.duration
          : duration! as Duration,
      statuses: identical(statuses, $absent)
          ? $self.statuses
          : statuses! as List<BoundaryStatus?>,
    );
  }

  @override
  BoundaryModel merge(BoundaryModel? other) {
    final $self = this as BoundaryModel;
    if (other == null) return $self;

    return BoundaryModel(
      value: other.value,
      labels: other.labels,
      mapping: other.mapping,
      status: other.status,
      duration: other.duration,
      statuses: other.statuses,
    );
  }
}

mixin _$BoundaryLeaf implements ElMergeModel<BoundaryLeaf> {
  static const BoundaryLeaf defaultModel = BoundaryLeaf(name: '');

  static BoundaryLeaf fromJson(Map<String, dynamic>? json) {
    if (json == null) return defaultModel;
    return BoundaryLeaf(
      name: $ElGenUtil.readString(json, "name", "name") ?? '',
    );
  }

  Map<String, dynamic> _toJsonBoundaryLeaf() {
    final $self = this as BoundaryLeaf;
    return {"name": $self.name};
  }

  BoundaryLeaf copyWith({Object? name = $absent}) {
    final $self = this as BoundaryLeaf;
    return BoundaryLeaf(
      name: identical(name, $absent) ? $self.name : name! as String,
    );
  }

  @override
  BoundaryLeaf merge(BoundaryLeaf? other) {
    final $self = this as BoundaryLeaf;
    if (other == null) return $self;

    return BoundaryLeaf(name: other.name);
  }
}

mixin _$NestedBoundaryModel implements ElMergeModel<NestedBoundaryModel> {
  static const NestedBoundaryModel defaultModel = NestedBoundaryModel(
    matrix: {},
    rows: [],
    leaves: {},
    sets: {},
    times: {},
    strictTimes: [],
  );

  static NestedBoundaryModel fromJson(Map<String, dynamic>? json) {
    if (json == null) return defaultModel;
    return NestedBoundaryModel(
      matrix:
          $ElGenUtil.readWithDecoder<Map<String, Map<String, int>>>(
            json,
            "matrix",
            (value) => value is Map
                ? value.map<String, Map<String, int>>(
                    (key, item) => MapEntry(
                      key as String,
                      (item as Map).map<String, int>(
                        (key, item) => MapEntry(key as String, item as int),
                      ),
                    ),
                  )
                : null,
            "matrix",
          ) ??
          {},
      rows:
          $ElGenUtil.readWithDecoder<List<Map<String, List<int?>>>>(
            json,
            "rows",
            (value) => value is List
                ? value
                      .map<Map<String, List<int?>>>(
                        (item) => (item as Map).map<String, List<int?>>(
                          (key, item) => MapEntry(
                            key as String,
                            (item as List)
                                .map<int?>(
                                  (item) => (item == null ? null : item as int),
                                )
                                .toList(),
                          ),
                        ),
                      )
                      .toList()
                : null,
            "rows",
          ) ??
          [],
      leaves:
          $ElGenUtil.readWithDecoder<Map<String, List<BoundaryLeaf?>>>(
            json,
            "leaves",
            (value) => value is Map
                ? value.map<String, List<BoundaryLeaf?>>(
                    (key, item) => MapEntry(
                      key as String,
                      (item as List)
                          .map<BoundaryLeaf?>(
                            (item) => (item == null
                                ? null
                                : BoundaryLeaf.defaultModel.fromJson(
                                    item is Map
                                        ? Map<String, dynamic>.from(item)
                                        : null,
                                  )),
                          )
                          .toList(),
                    ),
                  )
                : null,
            "leaves",
          ) ??
          {},
      sets:
          $ElGenUtil.readWithDecoder<Map<String, Set<int>>>(
            json,
            "sets",
            (value) => value is Map
                ? value.map<String, Set<int>>(
                    (key, item) => MapEntry(
                      key as String,
                      (item as Iterable)
                          .map<int>((item) => item as int)
                          .toSet(),
                    ),
                  )
                : null,
            "sets",
          ) ??
          {},
      optionalRows: $ElGenUtil.readWithDecoder<List<List<int>?>?>(
        json,
        "optionalRows",
        (value) => value is List
            ? value
                  .map<List<int>?>(
                    (item) => (item == null
                        ? null
                        : (item as List)
                              .map<int>((item) => item as int)
                              .toList()),
                  )
                  .toList()
            : null,
        "optional_rows",
      ),
      times:
          $ElGenUtil.readWithDecoder<Map<String, List<Duration?>>>(
            json,
            "times",
            (value) => value is Map
                ? value.map<String, List<Duration?>>(
                    (key, item) => MapEntry(
                      key as String,
                      (item as List)
                          .map(
                            (item) => $ElGenUtil.deserializeValue(
                              (const serializers.DurationUnits.units(
                                scale: 10,
                              )),
                              item,
                            ),
                          )
                          .whereType<Duration?>()
                          .toList(),
                    ),
                  )
                : null,
            "times",
          ) ??
          {},
      strictTimes:
          $ElGenUtil.readWithDecoder<List<Map<String, Duration>>>(
            json,
            "strictTimes",
            (value) => value is List
                ? value
                      .map<Map<String, Duration>>(
                        (item) => (() {
                          final result = <String, Duration>{};
                          for (final entry in (item as Map).entries) {
                            final decoded = $ElGenUtil.deserializeValue(
                              (const serializers.DurationUnits.units(
                                scale: 10,
                              )),
                              entry.value,
                            );
                            if (decoded is Duration) {
                              result[entry.key as String] = decoded;
                            }
                          }
                          return result;
                        })(),
                      )
                      .toList()
                : null,
            "strict_times",
          ) ??
          [],
    );
  }

  Map<String, dynamic> _toJsonNestedBoundaryModel() {
    final $self = this as NestedBoundaryModel;
    return {
      "matrix": $self.matrix.map(
        (key, item) =>
            MapEntry(key, item.map((key, item) => MapEntry(key, item))),
      ),
      "rows": $self.rows
          .map(
            (item) => item.map(
              (key, item) => MapEntry(key, item.map((item) => item).toList()),
            ),
          )
          .toList(),
      "leaves": $self.leaves.map(
        (key, item) =>
            MapEntry(key, item.map((item) => item?.toJson()).toList()),
      ),
      "sets": $self.sets.map(
        (key, item) => MapEntry(key, item.map((item) => item).toList()),
      ),
      "optionalRows": $self.optionalRows
          ?.map((item) => item?.map((item) => item).toList())
          .toList(),
      "times": $self.times.map(
        (key, item) => MapEntry(
          key,
          item
              .map(
                (item) =>
                    (const serializers.DurationUnits.units(scale: 10))
                        .serialize(item),
              )
              .toList(),
        ),
      ),
      "strictTimes": $self.strictTimes
          .map(
            (item) => item.map(
              (key, item) => MapEntry(
                key,
                (const serializers.DurationUnits.units(scale: 10))
                    .serialize(item),
              ),
            ),
          )
          .toList(),
    };
  }

  NestedBoundaryModel copyWith({
    Object? matrix = $absent,
    Object? rows = $absent,
    Object? leaves = $absent,
    Object? sets = $absent,
    Object? optionalRows = $absent,
    Object? times = $absent,
    Object? strictTimes = $absent,
  }) {
    final $self = this as NestedBoundaryModel;
    return NestedBoundaryModel(
      matrix: identical(matrix, $absent)
          ? $self.matrix
          : matrix! as Map<String, Map<String, int>>,
      rows: identical(rows, $absent)
          ? $self.rows
          : rows! as List<Map<String, List<int?>>>,
      leaves: identical(leaves, $absent)
          ? $self.leaves
          : leaves! as Map<String, List<BoundaryLeaf?>>,
      sets: identical(sets, $absent)
          ? $self.sets
          : sets! as Map<String, Set<int>>,
      optionalRows: identical(optionalRows, $absent)
          ? $self.optionalRows
          : optionalRows as List<List<int>?>?,
      times: identical(times, $absent)
          ? $self.times
          : times! as Map<String, List<Duration?>>,
      strictTimes: identical(strictTimes, $absent)
          ? $self.strictTimes
          : strictTimes! as List<Map<String, Duration>>,
    );
  }

  @override
  NestedBoundaryModel merge(NestedBoundaryModel? other) {
    final $self = this as NestedBoundaryModel;
    if (other == null) return $self;

    return NestedBoundaryModel(
      matrix: other.matrix,
      rows: other.rows,
      leaves: other.leaves,
      sets: other.sets,
      optionalRows: other.optionalRows ?? $self.optionalRows,
      times: other.times,
      strictTimes: other.strictTimes,
    );
  }
}
