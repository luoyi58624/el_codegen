/// 模型注解、序列化契约与生成代码运行时工具。
library;

export 'src/iconify.dart' show $ElIconify;
export 'src/model.dart' show ElModelGenerator, ElFieldGenerator, ElFieldEquality, ElMergeModel;
export 'src/serialize.dart'
    show
        ElSerialize,
        ElSerializeModel,
        ElEnumSerialize,
        ElDateTimeSerialize,
        ElDateTimeIso8601Serialize,
        ElDurationSerialize,
        ElUriSerialize,
        ElBigIntSerialize,
        ElUint8ListSerialize;
export 'src/source_generator.dart' show ElSourceGenerator;
export 'src/theme.dart' show ElThemeGenerator;
export 'src/util.dart' show $ElGenUtil;

/// 生成的 copyWith 用此值区分省略参数和显式传入 null。
const $absent = _Absent();

final class _Absent {
  const _Absent();
}
