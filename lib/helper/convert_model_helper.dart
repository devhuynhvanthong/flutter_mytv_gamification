import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tuple/tuple.dart';

dynamic stringConverter(dynamic value) => value?.toString();
JsonKey jsonKeySC(String name) => JsonKey(name: name, fromJson: stringConverter);

class Tuple2Converter<T1, T2>
    implements JsonConverter<Tuple2<T1, T2>?, Map<String, dynamic>?> {
  const Tuple2Converter();

  @override
  Tuple2<T1, T2>? fromJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    return Tuple2(json['item1'], json['item2']);
  }

  @override
  Map<String, dynamic>? toJson(Tuple2<T1, T2>? object) {
    if (object == null) return null;
    return {
      'item1': object.item1,
      'item2': object.item2,
    };
  }
}
