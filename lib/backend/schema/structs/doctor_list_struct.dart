// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DoctorListStruct extends BaseStruct {
  DoctorListStruct({
    int? id,
    String? image,
    String? dermatologist,
    String? drName,
    String? corse,
    String? price,
  })  : _id = id,
        _image = image,
        _dermatologist = dermatologist,
        _drName = drName,
        _corse = corse,
        _price = price;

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

  // "Dermatologist" field.
  String? _dermatologist;
  String get dermatologist => _dermatologist ?? '';
  set dermatologist(String? val) => _dermatologist = val;

  bool hasDermatologist() => _dermatologist != null;

  // "DrName" field.
  String? _drName;
  String get drName => _drName ?? '';
  set drName(String? val) => _drName = val;

  bool hasDrName() => _drName != null;

  // "Corse" field.
  String? _corse;
  String get corse => _corse ?? '';
  set corse(String? val) => _corse = val;

  bool hasCorse() => _corse != null;

  // "price" field.
  String? _price;
  String get price => _price ?? '';
  set price(String? val) => _price = val;

  bool hasPrice() => _price != null;

  static DoctorListStruct fromMap(Map<String, dynamic> data) =>
      DoctorListStruct(
        id: castToType<int>(data['id']),
        image: data['image'] as String?,
        dermatologist: data['Dermatologist'] as String?,
        drName: data['DrName'] as String?,
        corse: data['Corse'] as String?,
        price: data['price'] as String?,
      );

  static DoctorListStruct? maybeFromMap(dynamic data) => data is Map
      ? DoctorListStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'image': _image,
        'Dermatologist': _dermatologist,
        'DrName': _drName,
        'Corse': _corse,
        'price': _price,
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
        'Dermatologist': serializeParam(
          _dermatologist,
          ParamType.String,
        ),
        'DrName': serializeParam(
          _drName,
          ParamType.String,
        ),
        'Corse': serializeParam(
          _corse,
          ParamType.String,
        ),
        'price': serializeParam(
          _price,
          ParamType.String,
        ),
      }.withoutNulls;

  static DoctorListStruct fromSerializableMap(Map<String, dynamic> data) =>
      DoctorListStruct(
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
        dermatologist: deserializeParam(
          data['Dermatologist'],
          ParamType.String,
          false,
        ),
        drName: deserializeParam(
          data['DrName'],
          ParamType.String,
          false,
        ),
        corse: deserializeParam(
          data['Corse'],
          ParamType.String,
          false,
        ),
        price: deserializeParam(
          data['price'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'DoctorListStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DoctorListStruct &&
        id == other.id &&
        image == other.image &&
        dermatologist == other.dermatologist &&
        drName == other.drName &&
        corse == other.corse &&
        price == other.price;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([id, image, dermatologist, drName, corse, price]);
}

DoctorListStruct createDoctorListStruct({
  int? id,
  String? image,
  String? dermatologist,
  String? drName,
  String? corse,
  String? price,
}) =>
    DoctorListStruct(
      id: id,
      image: image,
      dermatologist: dermatologist,
      drName: drName,
      corse: corse,
      price: price,
    );
