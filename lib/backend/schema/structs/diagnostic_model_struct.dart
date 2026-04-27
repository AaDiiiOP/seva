// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DiagnosticModelStruct extends BaseStruct {
  DiagnosticModelStruct({
    int? id,
    String? image,
    String? name,
    String? subtext,
    String? price,
    bool? generalHealthCheckups,
    bool? bloodRelatedTests,
    bool? specializedTests,
  })  : _id = id,
        _image = image,
        _name = name,
        _subtext = subtext,
        _price = price,
        _generalHealthCheckups = generalHealthCheckups,
        _bloodRelatedTests = bloodRelatedTests,
        _specializedTests = specializedTests;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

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

  // "price" field.
  String? _price;
  String get price => _price ?? '';
  set price(String? val) => _price = val;

  bool hasPrice() => _price != null;

  // "GeneralHealthCheckups" field.
  bool? _generalHealthCheckups;
  bool get generalHealthCheckups => _generalHealthCheckups ?? false;
  set generalHealthCheckups(bool? val) => _generalHealthCheckups = val;

  bool hasGeneralHealthCheckups() => _generalHealthCheckups != null;

  // "Blood-RelatedTests" field.
  bool? _bloodRelatedTests;
  bool get bloodRelatedTests => _bloodRelatedTests ?? false;
  set bloodRelatedTests(bool? val) => _bloodRelatedTests = val;

  bool hasBloodRelatedTests() => _bloodRelatedTests != null;

  // "SpecializedTests" field.
  bool? _specializedTests;
  bool get specializedTests => _specializedTests ?? false;
  set specializedTests(bool? val) => _specializedTests = val;

  bool hasSpecializedTests() => _specializedTests != null;

  static DiagnosticModelStruct fromMap(Map<String, dynamic> data) =>
      DiagnosticModelStruct(
        id: castToType<int>(data['id']),
        image: data['image'] as String?,
        name: data['name'] as String?,
        subtext: data['subtext'] as String?,
        price: data['price'] as String?,
        generalHealthCheckups: data['GeneralHealthCheckups'] as bool?,
        bloodRelatedTests: data['Blood-RelatedTests'] as bool?,
        specializedTests: data['SpecializedTests'] as bool?,
      );

  static DiagnosticModelStruct? maybeFromMap(dynamic data) => data is Map
      ? DiagnosticModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'image': _image,
        'name': _name,
        'subtext': _subtext,
        'price': _price,
        'GeneralHealthCheckups': _generalHealthCheckups,
        'Blood-RelatedTests': _bloodRelatedTests,
        'SpecializedTests': _specializedTests,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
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
        'price': serializeParam(
          _price,
          ParamType.String,
        ),
        'GeneralHealthCheckups': serializeParam(
          _generalHealthCheckups,
          ParamType.bool,
        ),
        'Blood-RelatedTests': serializeParam(
          _bloodRelatedTests,
          ParamType.bool,
        ),
        'SpecializedTests': serializeParam(
          _specializedTests,
          ParamType.bool,
        ),
      }.withoutNulls;

  static DiagnosticModelStruct fromSerializableMap(Map<String, dynamic> data) =>
      DiagnosticModelStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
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
        price: deserializeParam(
          data['price'],
          ParamType.String,
          false,
        ),
        generalHealthCheckups: deserializeParam(
          data['GeneralHealthCheckups'],
          ParamType.bool,
          false,
        ),
        bloodRelatedTests: deserializeParam(
          data['Blood-RelatedTests'],
          ParamType.bool,
          false,
        ),
        specializedTests: deserializeParam(
          data['SpecializedTests'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'DiagnosticModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DiagnosticModelStruct &&
        id == other.id &&
        image == other.image &&
        name == other.name &&
        subtext == other.subtext &&
        price == other.price &&
        generalHealthCheckups == other.generalHealthCheckups &&
        bloodRelatedTests == other.bloodRelatedTests &&
        specializedTests == other.specializedTests;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        image,
        name,
        subtext,
        price,
        generalHealthCheckups,
        bloodRelatedTests,
        specializedTests
      ]);
}

DiagnosticModelStruct createDiagnosticModelStruct({
  int? id,
  String? image,
  String? name,
  String? subtext,
  String? price,
  bool? generalHealthCheckups,
  bool? bloodRelatedTests,
  bool? specializedTests,
}) =>
    DiagnosticModelStruct(
      id: id,
      image: image,
      name: name,
      subtext: subtext,
      price: price,
      generalHealthCheckups: generalHealthCheckups,
      bloodRelatedTests: bloodRelatedTests,
      specializedTests: specializedTests,
    );
