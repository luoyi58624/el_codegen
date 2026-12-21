import 'package:meta/meta_meta.dart' show Target, TargetKind;

/// 可叠加的数据模型。T 是当前模型或继承链中最先开启合并的基类。
abstract interface class ElMergeModel<T extends Object> {
  /// 保留本侧未被 [other] 声明的字段。
  T merge(T? other);

  /// 异构变量表只合并同一具体类型的模型，其他值由后声明的一侧覆盖。
  static Object mergeValue(Object base, Object other) {
    if (base is ElMergeModel<Object> && base.runtimeType == other.runtimeType) {
      return base.merge(other);
    }
    return other;
  }
}

@Target({TargetKind.classType})
class ElModelGenerator {
  /// 生成通用的操作数据模型方法：json序列化、copyWith对象克隆等...
  ///
  /// 模型须混入同库私有 `_$类名`，根据无名构造函数的命名参数收集字段，支持 this、super 和同名字段的初始化参数。
  /// 重建模型时不支持位置参数；泛型模型、抽象类和缺少无名构造的模型会在生成阶段报错。
  ///
  /// 提示：[fromJson] 是 [formJson]（历史拼写错误）的正确拼写，二者等价，推荐使用 [fromJson]
  const ElModelGenerator({
    bool? fromJson,
    bool formJson = false,
    this.toJson = false,
    this.copyWith = false,
    this.merge = false,
    this.generateEquality = false,
    this.useAbsent = true,
    this.toJsonUnderline = false,
  }) : formJson = fromJson ?? formJson;

  /// 默认开启所有功能
  const ElModelGenerator.all({
    this.formJson = true,
    this.toJson = true,
    this.copyWith = true,
    this.merge = true,
    this.generateEquality = true,
    this.useAbsent = true,
    this.toJsonUnderline = false,
  });

  /// 生成 JSON 方法与相等性。
  const ElModelGenerator.json({
    this.formJson = true,
    this.toJson = true,
    this.copyWith = false,
    this.merge = false,
    this.generateEquality = true,
    this.useAbsent = true,
    this.toJsonUnderline = false,
  });

  /// 生成复制、合并方法与相等性。
  const ElModelGenerator.copy({
    this.formJson = false,
    this.toJson = false,
    this.copyWith = true,
    this.merge = true,
    this.generateEquality = true,
    this.useAbsent = true,
    this.toJsonUnderline = false,
  });

  /// 实例复制是否通过 `$absent` 区分省略和显式 `null`。
  final bool useAbsent;

  /// 在私有 mixin 中生成静态 fromJson，模型可通过命名工厂转发。
  /// ```dart
  /// @override
  /// TestModel fromJson(Map<String, dynamic>? json) => _$TestModel.fromJson(json);
  /// ```
  final bool formJson;

  /// 生成 toJson 方法
  /// ```dart
  /// @override
  /// Map<String, dynamic> toJson() => _toJsonTestModel();
  /// ```
  ///
  /// 提示：序列化类需要继承 [ElSerializeModel] 序列号模型接口，所以生成带模型名的私有辅助方法，避免继承链中的同名辅助方法相互覆盖
  final bool toJson;

  /// 生成 copyWith 方法。复制始终整字段替换，不调用字段的 merge。
  ///
  /// [useAbsent] 为 true 时，省略参数保留原值，显式 null 清空可空字段；
  /// 非空字段拒绝 null。关闭后保留字段参数类型，null 表示沿用原值。
  final bool copyWith;

  /// 生成 merge 方法并实现 [ElMergeModel]，同时开启 [copyWith]。
  ///
  /// merge 是声明合并语义:other 侧字段为 null 表示"未声明、保留本侧",
  /// 与 copyWith 的显式 null 置空解耦(生成体不再经 copyWith 转发)。
  final bool merge;

  /// 生成实例 `==` 与 `hashCode`，不需要 Equatable 或 props 转发。
  ///
  /// 同一运行时类型才比较字段。List 按顺序比较，Set、Map 按无序内容比较，
  /// 嵌套集合递归比较并生成配套哈希；继承时复用父类相等性并比较子类字段。
  /// 已有手写相等性时须关闭此项，避免生成实现被模型本身覆盖。
  final bool generateEquality;

  /// 将对象转成 json 时，是否将驼峰命名的字段转成下划线，此属性默认为 false
  final bool toJsonUnderline;
}

/// 模型字段的相等性与哈希策略。
enum ElFieldEquality {
  /// 依照字段类型生成比较，集合默认递归比较内容。
  auto,

  /// 非空键值的 Map 按键浅比较，值必须具有相同的运行时类型。
  typedMap,
}

@Target({TargetKind.field})
class ElFieldGenerator {
  /// 模型字段注解
  const ElFieldGenerator({this.jsonKey, this.defaultValue, this.useMerge, this.equality = ElFieldEquality.auto});

  /// 仅控制生成的相等性与哈希，不改变字段的合并方式。
  final ElFieldEquality equality;

  /// 序列化、反序列化时指定映射的 json key
  final String? jsonKey;

  /// 指定默认值，当反序列化时如果 json 没有目标参数、或者目标类型转换失败时将使用此默认值
  final dynamic defaultValue;

  /// 在生成 merge 方法时，是否对目标字段递归合并（不影响 copyWith）：
  ///
  /// - 对象字段：仅标记 true 时应用类型提供的 merge 方法，默认整字段替换
  /// - Map 字段：标 true 后按集合语义合并——value 类型可 merge 时逐 key 深合并，
  ///   value 声明为 Object 时按 [ElMergeModel.mergeValue] 合并，其余类型由后表覆盖同名 key；
  ///   默认（不标）整体替换
  /// - List / Set 字段：不支持（CSS 单条声明语义即整体替换），标 true 编译期报错
  final bool? useMerge;
}
