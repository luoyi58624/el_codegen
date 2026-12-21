// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../models/test.dart';

// **************************************************************************
// _ModelGenerator
// **************************************************************************

mixin _$TestModel implements ElMergeModel<TestModel> {
  static final TestModel defaultModel = TestModel(
    stringField: '',
    stringField3: "hello",
    stringField4: "hello",
    numField: 0.0,
    numField3: 10.0,
    numField4: 10,
    intField: 0,
    intField3: 10,
    intField4: 20,
    doubleField: 0.0,
    doubleField3: 10.0,
    doubleField4: 10.0,
    boolField: false,
    boolField3: true,
    boolField4: true,
    listField: [
      1,
      "hello",
      false,
      ["hihi"],
    ],
    listField2: [1, "hello", false],
    listStringField: [],
    listStringField3: ["hello", "world"],
    listIntField: [],
    listIntField3: [1, 2, 3, 4, 5],
    listDoubleField: [],
    listDoubleField3: [1, 2, 3, 4, 5],
    setField: {"hihi"},
    mapField: {},
    mapField2: {
      "name": "hihi",
      "child": {"age": 20},
    },
    userModel: UserModel.defaultModel,
    userModel2: const UserModel(
      username: "hihi",
      age: 30,
      count: null,
      child: UserModel(
        username: "xx",
        age: 14,
        count: null,
        child: null,
        children: null,
        animalMap: null,
        mapField: null,
        startDate: null,
        endDate: null,
      ),
      children: [
        UserModel(
          username: "one",
          age: 18,
          count: null,
          child: null,
          children: null,
          animalMap: null,
          mapField: null,
          startDate: null,
          endDate: null,
        ),
        UserModel(
          username: "two",
          age: 4,
          count: null,
          child: null,
          children: null,
          animalMap: null,
          mapField: null,
          startDate: null,
          endDate: null,
        ),
      ],
      animalMap: {
        "one": AnimalModel(name: "旺财", type: "小狗"),
        "two": AnimalModel(name: "小白", type: "猫咪"),
      },
      mapField: null,
      startDate: null,
      endDate: null,
    ),
    myAnimal: AnimalModel.defaultModel,
    myDog: const AnimalModel(name: "旺财", type: "小狗"),
    animalList: [
      const AnimalModel(name: "旺财", type: "小狗"),
      const AnimalModel(name: "小白", type: "猫咪"),
    ],
  );

  static TestModel fromJson(Map<String, dynamic>? json) {
    if (json == null) return defaultModel;
    return TestModel(
      stringField:
          $ElGenUtil.readString(json, "custom_string", "custom_string") ?? '',
      stringField2: $ElGenUtil.readString(
        json,
        "stringField2",
        "string_field2",
      ),
      stringField3:
          $ElGenUtil.readString(json, "stringField3", "string_field3") ??
          "hello",
      stringField4:
          $ElGenUtil.readString(json, "stringField4", "string_field4") ??
          "hello",
      numField: $ElGenUtil.readNum(json, "numField", "num_field") ?? 0.0,
      numField2: $ElGenUtil.readNum(json, "numField2", "num_field2"),
      numField3: $ElGenUtil.readNum(json, "numField3", "num_field3") ?? 10.0,
      numField4: $ElGenUtil.readNum(json, "numField4", "num_field4") ?? 10,
      intField: $ElGenUtil.readInt(json, "intField", "int_field") ?? 0,
      intField2: $ElGenUtil.readInt(json, "intField2", "int_field2"),
      intField3: $ElGenUtil.readInt(json, "intField3", "int_field3") ?? 10,
      intField4: $ElGenUtil.readInt(json, "intField4", "int_field4") ?? 20,
      doubleField:
          $ElGenUtil.readDouble(json, "doubleField", "double_field") ?? 0.0,
      doubleField2: $ElGenUtil.readDouble(
        json,
        "doubleField2",
        "double_field2",
      ),
      doubleField3:
          $ElGenUtil.readDouble(json, "doubleField3", "double_field3") ?? 10.0,
      doubleField4:
          $ElGenUtil.readDouble(json, "doubleField4", "double_field4") ?? 10.0,
      boolField: $ElGenUtil.readBool(json, "boolField", "bool_field") ?? false,
      boolField2: $ElGenUtil.readBool(json, "boolField2", "bool_field2"),
      boolField3:
          $ElGenUtil.readBool(json, "boolField3", "bool_field3") ?? true,
      boolField4:
          $ElGenUtil.readBool(json, "custom_bool", "custom_bool") ?? true,
      listField:
          $ElGenUtil.readList<dynamic>(json, "listField", null, "list_field") ??
          [
            1,
            "hello",
            false,
            ["hihi"],
          ],
      listField2:
          $ElGenUtil.readList<dynamic>(
            json,
            "listField2",
            null,
            "list_field2",
          ) ??
          [1, "hello", false],
      listStringField:
          $ElGenUtil.readList<String>(
            json,
            "listStringField",
            null,
            "list_string_field",
          ) ??
          [],
      listStringField2: $ElGenUtil.readList<String>(
        json,
        "listStringField2",
        null,
        "list_string_field2",
      ),
      listStringField3:
          $ElGenUtil.readList<String>(
            json,
            "listStringField3",
            null,
            "list_string_field3",
          ) ??
          ["hello", "world"],
      listStringField4: $ElGenUtil.readList<String>(
        json,
        "listStringField4",
        null,
        "list_string_field4",
      ),
      listIntField:
          $ElGenUtil.readList<int>(
            json,
            "listIntField",
            null,
            "list_int_field",
          ) ??
          [],
      listIntField2: $ElGenUtil.readList<int>(
        json,
        "listIntField2",
        null,
        "list_int_field2",
      ),
      listIntField3:
          $ElGenUtil.readList<int>(
            json,
            "listIntField3",
            null,
            "list_int_field3",
          ) ??
          [1, 2, 3, 4, 5],
      listIntField4: $ElGenUtil.readList<int>(
        json,
        "listIntField4",
        null,
        "list_int_field4",
      ),
      listDoubleField:
          $ElGenUtil.readList<double>(
            json,
            "listDoubleField",
            null,
            "list_double_field",
          ) ??
          [],
      listDoubleField2: $ElGenUtil.readList<double>(
        json,
        "listDoubleField2",
        null,
        "list_double_field2",
      ),
      listDoubleField3:
          $ElGenUtil.readList<double>(
            json,
            "listDoubleField3",
            null,
            "list_double_field3",
          ) ??
          [1, 2, 3, 4, 5],
      listDoubleField4: $ElGenUtil.readList<double>(
        json,
        "listDoubleField4",
        null,
        "list_double_field4",
      ),
      setField:
          $ElGenUtil.readSet<dynamic>(json, "setField", null, "set_field") ??
          {"hihi"},
      setField2: $ElGenUtil.readSet<dynamic>(
        json,
        "setField2",
        null,
        "set_field2",
      ),
      mapField:
          $ElGenUtil.readMap<dynamic>(json, "mapField", null, "map_field") ??
          {},
      mapField2:
          $ElGenUtil.readMap<dynamic>(json, "mapField2", null, "map_field2") ??
          {
            "name": "hihi",
            "child": {"age": 20},
          },
      userModel:
          $ElGenUtil.readModel<UserModel>(
            json,
            "userModel",
            UserModel.defaultModel,
            "user_model",
          ) ??
          UserModel.defaultModel,
      userModel2:
          $ElGenUtil.readModel<UserModel?>(
            json,
            "userModel2",
            UserModel.defaultModel,
            "user_model2",
          ) ??
          const UserModel(
            username: "hihi",
            age: 30,
            count: null,
            child: UserModel(
              username: "xx",
              age: 14,
              count: null,
              child: null,
              children: null,
              animalMap: null,
              mapField: null,
              startDate: null,
              endDate: null,
            ),
            children: [
              UserModel(
                username: "one",
                age: 18,
                count: null,
                child: null,
                children: null,
                animalMap: null,
                mapField: null,
                startDate: null,
                endDate: null,
              ),
              UserModel(
                username: "two",
                age: 4,
                count: null,
                child: null,
                children: null,
                animalMap: null,
                mapField: null,
                startDate: null,
                endDate: null,
              ),
            ],
            animalMap: {
              "one": AnimalModel(name: "旺财", type: "小狗"),
              "two": AnimalModel(name: "小白", type: "猫咪"),
            },
            mapField: null,
            startDate: null,
            endDate: null,
          ),
      myAnimal:
          $ElGenUtil.readModel<AnimalModel>(
            json,
            "my_animal_model",
            AnimalModel.defaultModel,
            "my_animal_model",
          ) ??
          AnimalModel.defaultModel,
      myDog:
          $ElGenUtil.readModel<AnimalModel?>(
            json,
            "myDog",
            AnimalModel.defaultModel,
            "my_dog",
          ) ??
          const AnimalModel(name: "旺财", type: "小狗"),
      animalList:
          $ElGenUtil.readList<AnimalModel>(
            json,
            "animalList",
            AnimalModel.defaultModel,
            "animal_list",
          ) ??
          [
            const AnimalModel(name: "旺财", type: "小狗"),
            const AnimalModel(name: "小白", type: "猫咪"),
          ],
      startDate: $ElGenUtil.readWithSerializer<DateTime?>(
        json,
        "startDate",
        (const ElDateTimeSerialize()),
        "start_date",
      ),
    );
  }

  Map<String, dynamic> _toJsonTestModel() {
    final $self = this as TestModel;
    return {
      "custom_string": $self.stringField,
      "string_field2": $self.stringField2,
      "string_field3": $self.stringField3,
      "string_field4": $self.stringField4,
      "num_field": $self.numField,
      "num_field2": $self.numField2,
      "num_field3": $self.numField3,
      "num_field4": $self.numField4,
      "int_field": $self.intField,
      "int_field2": $self.intField2,
      "int_field3": $self.intField3,
      "int_field4": $self.intField4,
      "double_field": $self.doubleField,
      "double_field2": $self.doubleField2,
      "double_field3": $self.doubleField3,
      "double_field4": $self.doubleField4,
      "bool_field": $self.boolField,
      "bool_field2": $self.boolField2,
      "bool_field3": $self.boolField3,
      "custom_bool": $self.boolField4,
      "list_field": $self.listField,
      "list_field2": $self.listField2,
      "list_string_field": $self.listStringField,
      "list_string_field2": $self.listStringField2,
      "list_string_field3": $self.listStringField3,
      "list_string_field4": $self.listStringField4,
      "list_int_field": $self.listIntField,
      "list_int_field2": $self.listIntField2,
      "list_int_field3": $self.listIntField3,
      "list_int_field4": $self.listIntField4,
      "list_double_field": $self.listDoubleField,
      "list_double_field2": $self.listDoubleField2,
      "list_double_field3": $self.listDoubleField3,
      "list_double_field4": $self.listDoubleField4,
      "set_field": $self.setField.toList(),
      "set_field2": $self.setField2?.toList(),
      "map_field": $self.mapField,
      "map_field2": $self.mapField2,
      "user_model": $self.userModel.toJson(),
      "user_model2": $self.userModel2?.toJson(),
      "my_animal_model": $self.myAnimal.toJson(),
      "my_dog": $self.myDog?.toJson(),
      "animal_list": $self.animalList.map((e) => e.toJson()).toList(),
      "start_date": (const ElDateTimeSerialize()).serialize($self.startDate),
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! TestModel || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as TestModel;
    return $self.stringField == other.stringField &&
        $self.stringField2 == other.stringField2 &&
        $self.stringField3 == other.stringField3 &&
        $self.stringField4 == other.stringField4 &&
        $self.numField == other.numField &&
        $self.numField2 == other.numField2 &&
        $self.numField3 == other.numField3 &&
        $self.numField4 == other.numField4 &&
        $self.intField == other.intField &&
        $self.intField2 == other.intField2 &&
        $self.intField3 == other.intField3 &&
        $self.intField4 == other.intField4 &&
        $self.doubleField == other.doubleField &&
        $self.doubleField2 == other.doubleField2 &&
        $self.doubleField3 == other.doubleField3 &&
        $self.doubleField4 == other.doubleField4 &&
        $self.boolField == other.boolField &&
        $self.boolField2 == other.boolField2 &&
        $self.boolField3 == other.boolField3 &&
        $self.boolField4 == other.boolField4 &&
        $ElGenUtil.valueEquals($self.listField, other.listField) &&
        $ElGenUtil.valueEquals($self.listField2, other.listField2) &&
        $ElGenUtil.valueEquals($self.listStringField, other.listStringField) &&
        $ElGenUtil.valueEquals(
          $self.listStringField2,
          other.listStringField2,
        ) &&
        $ElGenUtil.valueEquals(
          $self.listStringField3,
          other.listStringField3,
        ) &&
        $ElGenUtil.valueEquals(
          $self.listStringField4,
          other.listStringField4,
        ) &&
        $ElGenUtil.valueEquals($self.listIntField, other.listIntField) &&
        $ElGenUtil.valueEquals($self.listIntField2, other.listIntField2) &&
        $ElGenUtil.valueEquals($self.listIntField3, other.listIntField3) &&
        $ElGenUtil.valueEquals($self.listIntField4, other.listIntField4) &&
        $ElGenUtil.valueEquals($self.listDoubleField, other.listDoubleField) &&
        $ElGenUtil.valueEquals(
          $self.listDoubleField2,
          other.listDoubleField2,
        ) &&
        $ElGenUtil.valueEquals(
          $self.listDoubleField3,
          other.listDoubleField3,
        ) &&
        $ElGenUtil.valueEquals(
          $self.listDoubleField4,
          other.listDoubleField4,
        ) &&
        $ElGenUtil.valueEquals($self.setField, other.setField) &&
        $ElGenUtil.valueEquals($self.setField2, other.setField2) &&
        $ElGenUtil.valueEquals($self.mapField, other.mapField) &&
        $ElGenUtil.valueEquals($self.mapField2, other.mapField2) &&
        $self.userModel == other.userModel &&
        $self.userModel2 == other.userModel2 &&
        $self.myAnimal == other.myAnimal &&
        $self.myDog == other.myDog &&
        $ElGenUtil.valueEquals($self.animalList, other.animalList) &&
        $self.startDate == other.startDate;
  }

  @override
  int get hashCode {
    final $self = this as TestModel;
    return Object.hashAll([
      runtimeType,
      $self.stringField.hashCode,
      $self.stringField2.hashCode,
      $self.stringField3.hashCode,
      $self.stringField4.hashCode,
      $self.numField.hashCode,
      $self.numField2.hashCode,
      $self.numField3.hashCode,
      $self.numField4.hashCode,
      $self.intField.hashCode,
      $self.intField2.hashCode,
      $self.intField3.hashCode,
      $self.intField4.hashCode,
      $self.doubleField.hashCode,
      $self.doubleField2.hashCode,
      $self.doubleField3.hashCode,
      $self.doubleField4.hashCode,
      $self.boolField.hashCode,
      $self.boolField2.hashCode,
      $self.boolField3.hashCode,
      $self.boolField4.hashCode,
      $ElGenUtil.valueHash($self.listField),
      $ElGenUtil.valueHash($self.listField2),
      $ElGenUtil.valueHash($self.listStringField),
      $ElGenUtil.valueHash($self.listStringField2),
      $ElGenUtil.valueHash($self.listStringField3),
      $ElGenUtil.valueHash($self.listStringField4),
      $ElGenUtil.valueHash($self.listIntField),
      $ElGenUtil.valueHash($self.listIntField2),
      $ElGenUtil.valueHash($self.listIntField3),
      $ElGenUtil.valueHash($self.listIntField4),
      $ElGenUtil.valueHash($self.listDoubleField),
      $ElGenUtil.valueHash($self.listDoubleField2),
      $ElGenUtil.valueHash($self.listDoubleField3),
      $ElGenUtil.valueHash($self.listDoubleField4),
      $ElGenUtil.valueHash($self.setField),
      $ElGenUtil.valueHash($self.setField2),
      $ElGenUtil.valueHash($self.mapField),
      $ElGenUtil.valueHash($self.mapField2),
      $self.userModel.hashCode,
      $self.userModel2.hashCode,
      $self.myAnimal.hashCode,
      $self.myDog.hashCode,
      $ElGenUtil.valueHash($self.animalList),
      $self.startDate.hashCode,
    ]);
  }

  TestModel copyWith({
    Object? stringField = $absent,
    Object? stringField2 = $absent,
    Object? stringField3 = $absent,
    Object? stringField4 = $absent,
    Object? numField = $absent,
    Object? numField2 = $absent,
    Object? numField3 = $absent,
    Object? numField4 = $absent,
    Object? intField = $absent,
    Object? intField2 = $absent,
    Object? intField3 = $absent,
    Object? intField4 = $absent,
    Object? doubleField = $absent,
    Object? doubleField2 = $absent,
    Object? doubleField3 = $absent,
    Object? doubleField4 = $absent,
    Object? boolField = $absent,
    Object? boolField2 = $absent,
    Object? boolField3 = $absent,
    Object? boolField4 = $absent,
    Object? listField = $absent,
    Object? listField2 = $absent,
    Object? listStringField = $absent,
    Object? listStringField2 = $absent,
    Object? listStringField3 = $absent,
    Object? listStringField4 = $absent,
    Object? listIntField = $absent,
    Object? listIntField2 = $absent,
    Object? listIntField3 = $absent,
    Object? listIntField4 = $absent,
    Object? listDoubleField = $absent,
    Object? listDoubleField2 = $absent,
    Object? listDoubleField3 = $absent,
    Object? listDoubleField4 = $absent,
    Object? setField = $absent,
    Object? setField2 = $absent,
    Object? mapField = $absent,
    Object? mapField2 = $absent,
    Object? userModel = $absent,
    Object? userModel2 = $absent,
    Object? myAnimal = $absent,
    Object? myDog = $absent,
    Object? animalList = $absent,
    Object? startDate = $absent,
  }) {
    final $self = this as TestModel;
    return TestModel(
      stringField: identical(stringField, $absent)
          ? $self.stringField
          : stringField! as String,
      stringField2: identical(stringField2, $absent)
          ? $self.stringField2
          : stringField2 as String?,
      stringField3: identical(stringField3, $absent)
          ? $self.stringField3
          : stringField3! as String,
      stringField4: identical(stringField4, $absent)
          ? $self.stringField4
          : stringField4 as String?,
      numField: identical(numField, $absent)
          ? $self.numField
          : numField! as num,
      numField2: identical(numField2, $absent)
          ? $self.numField2
          : numField2 as num?,
      numField3: identical(numField3, $absent)
          ? $self.numField3
          : numField3! as num,
      numField4: identical(numField4, $absent)
          ? $self.numField4
          : numField4 as num?,
      intField: identical(intField, $absent)
          ? $self.intField
          : intField! as int,
      intField2: identical(intField2, $absent)
          ? $self.intField2
          : intField2 as int?,
      intField3: identical(intField3, $absent)
          ? $self.intField3
          : intField3! as int,
      intField4: identical(intField4, $absent)
          ? $self.intField4
          : intField4 as int?,
      doubleField: identical(doubleField, $absent)
          ? $self.doubleField
          : (doubleField! as num).toDouble(),
      doubleField2: identical(doubleField2, $absent)
          ? $self.doubleField2
          : (doubleField2 as num?)?.toDouble(),
      doubleField3: identical(doubleField3, $absent)
          ? $self.doubleField3
          : (doubleField3! as num).toDouble(),
      doubleField4: identical(doubleField4, $absent)
          ? $self.doubleField4
          : (doubleField4 as num?)?.toDouble(),
      boolField: identical(boolField, $absent)
          ? $self.boolField
          : boolField! as bool,
      boolField2: identical(boolField2, $absent)
          ? $self.boolField2
          : boolField2 as bool?,
      boolField3: identical(boolField3, $absent)
          ? $self.boolField3
          : boolField3! as bool,
      boolField4: identical(boolField4, $absent)
          ? $self.boolField4
          : boolField4 as bool?,
      listField: identical(listField, $absent)
          ? $self.listField
          : listField! as List<dynamic>,
      listField2: identical(listField2, $absent)
          ? $self.listField2
          : listField2 as List<dynamic>?,
      listStringField: identical(listStringField, $absent)
          ? $self.listStringField
          : listStringField! as List<String>,
      listStringField2: identical(listStringField2, $absent)
          ? $self.listStringField2
          : listStringField2 as List<String>?,
      listStringField3: identical(listStringField3, $absent)
          ? $self.listStringField3
          : listStringField3! as List<String>,
      listStringField4: identical(listStringField4, $absent)
          ? $self.listStringField4
          : listStringField4 as List<String>?,
      listIntField: identical(listIntField, $absent)
          ? $self.listIntField
          : listIntField! as List<int>,
      listIntField2: identical(listIntField2, $absent)
          ? $self.listIntField2
          : listIntField2 as List<int>?,
      listIntField3: identical(listIntField3, $absent)
          ? $self.listIntField3
          : listIntField3! as List<int>,
      listIntField4: identical(listIntField4, $absent)
          ? $self.listIntField4
          : listIntField4 as List<int>?,
      listDoubleField: identical(listDoubleField, $absent)
          ? $self.listDoubleField
          : listDoubleField! as List<double>,
      listDoubleField2: identical(listDoubleField2, $absent)
          ? $self.listDoubleField2
          : listDoubleField2 as List<double>?,
      listDoubleField3: identical(listDoubleField3, $absent)
          ? $self.listDoubleField3
          : listDoubleField3! as List<double>,
      listDoubleField4: identical(listDoubleField4, $absent)
          ? $self.listDoubleField4
          : listDoubleField4 as List<double>?,
      setField: identical(setField, $absent)
          ? $self.setField
          : setField! as Set<dynamic>,
      setField2: identical(setField2, $absent)
          ? $self.setField2
          : setField2 as Set<dynamic>?,
      mapField: identical(mapField, $absent)
          ? $self.mapField
          : mapField! as Map<String, dynamic>,
      mapField2: identical(mapField2, $absent)
          ? $self.mapField2
          : mapField2 as Map<String, dynamic>?,
      userModel: identical(userModel, $absent)
          ? $self.userModel
          : userModel! as UserModel,
      userModel2: identical(userModel2, $absent)
          ? $self.userModel2
          : userModel2 as UserModel?,
      myAnimal: identical(myAnimal, $absent)
          ? $self.myAnimal
          : myAnimal! as AnimalModel,
      myDog: identical(myDog, $absent) ? $self.myDog : myDog as AnimalModel?,
      animalList: identical(animalList, $absent)
          ? $self.animalList
          : animalList! as List<AnimalModel>,
      startDate: identical(startDate, $absent)
          ? $self.startDate
          : startDate as DateTime?,
    );
  }

  @override
  TestModel merge(TestModel? other) {
    final $self = this as TestModel;
    if (other == null) return $self;
    final $userModel = other.userModel;

    return TestModel(
      stringField: other.stringField,
      stringField2: other.stringField2 ?? $self.stringField2,
      stringField3: other.stringField3,
      stringField4: other.stringField4 ?? $self.stringField4,
      numField: other.numField,
      numField2: other.numField2 ?? $self.numField2,
      numField3: other.numField3,
      numField4: other.numField4 ?? $self.numField4,
      intField: other.intField,
      intField2: other.intField2 ?? $self.intField2,
      intField3: other.intField3,
      intField4: other.intField4 ?? $self.intField4,
      doubleField: other.doubleField,
      doubleField2: other.doubleField2 ?? $self.doubleField2,
      doubleField3: other.doubleField3,
      doubleField4: other.doubleField4 ?? $self.doubleField4,
      boolField: other.boolField,
      boolField2: other.boolField2 ?? $self.boolField2,
      boolField3: other.boolField3,
      boolField4: other.boolField4 ?? $self.boolField4,
      listField: other.listField,
      listField2: other.listField2 ?? $self.listField2,
      listStringField: other.listStringField,
      listStringField2: other.listStringField2 ?? $self.listStringField2,
      listStringField3: other.listStringField3,
      listStringField4: other.listStringField4 ?? $self.listStringField4,
      listIntField: other.listIntField,
      listIntField2: other.listIntField2 ?? $self.listIntField2,
      listIntField3: other.listIntField3,
      listIntField4: other.listIntField4 ?? $self.listIntField4,
      listDoubleField: other.listDoubleField,
      listDoubleField2: other.listDoubleField2 ?? $self.listDoubleField2,
      listDoubleField3: other.listDoubleField3,
      listDoubleField4: other.listDoubleField4 ?? $self.listDoubleField4,
      setField: other.setField,
      setField2: other.setField2 ?? $self.setField2,
      mapField: other.mapField,
      mapField2: other.mapField2 ?? $self.mapField2,
      userModel: $self.userModel.merge($userModel),
      userModel2: other.userModel2 ?? $self.userModel2,
      myAnimal: other.myAnimal,
      myDog: other.myDog ?? $self.myDog,
      animalList: other.animalList,
      startDate: other.startDate ?? $self.startDate,
    );
  }
}
