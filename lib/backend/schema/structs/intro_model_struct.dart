// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class IntroModelStruct extends BaseStruct {
  IntroModelStruct({
    String? image,
    String? name,
    String? subtext,
  })  : _image = image,
        _name = name,
        _subtext = subtext;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "subtext" field.
  String? _subtext;
  String get subtext => _subtext ?? '';
  set subtext(String? val) => _subtext = val;

  bool hasSubtext() => _subtext != null;

  static IntroModelStruct fromMap(Map<String, dynamic> data) =>
      IntroModelStruct(
        image: data['image'] as String?,
        name: data['name'] as String?,
        subtext: data['subtext'] as String?,
      );

  static IntroModelStruct? maybeFromMap(dynamic data) => data is Map
      ? IntroModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'image': _image,
        'name': _name,
        'subtext': _subtext,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'subtext': serializeParam(
          _subtext,
          ParamType.String,
        ),
      }.withoutNulls;

  static IntroModelStruct fromSerializableMap(Map<String, dynamic> data) =>
      IntroModelStruct(
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        subtext: deserializeParam(
          data['subtext'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'IntroModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is IntroModelStruct &&
        image == other.image &&
        name == other.name &&
        subtext == other.subtext;
  }

  @override
  int get hashCode => const ListEquality().hash([image, name, subtext]);
}

IntroModelStruct createIntroModelStruct({
  String? image,
  String? name,
  String? subtext,
}) =>
    IntroModelStruct(
      image: image,
      name: name,
      subtext: subtext,
    );
