// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PharmacyModelStruct extends BaseStruct {
  PharmacyModelStruct({
    int? id,
    String? image,
    String? name,
    String? subtext,
    String? ml,
    String? price,
    bool? topPickes,
    bool? babyProducts,
    bool? oralBodyCare,
  })  : _id = id,
        _image = image,
        _name = name,
        _subtext = subtext,
        _ml = ml,
        _price = price,
        _topPickes = topPickes,
        _babyProducts = babyProducts,
        _oralBodyCare = oralBodyCare;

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

  // "ml" field.
  String? _ml;
  String get ml => _ml ?? '';
  set ml(String? val) => _ml = val;

  bool hasMl() => _ml != null;

  // "price" field.
  String? _price;
  String get price => _price ?? '';
  set price(String? val) => _price = val;

  bool hasPrice() => _price != null;

  // "topPickes" field.
  bool? _topPickes;
  bool get topPickes => _topPickes ?? false;
  set topPickes(bool? val) => _topPickes = val;

  bool hasTopPickes() => _topPickes != null;

  // "babyProducts" field.
  bool? _babyProducts;
  bool get babyProducts => _babyProducts ?? false;
  set babyProducts(bool? val) => _babyProducts = val;

  bool hasBabyProducts() => _babyProducts != null;

  // "oralBodyCare" field.
  bool? _oralBodyCare;
  bool get oralBodyCare => _oralBodyCare ?? false;
  set oralBodyCare(bool? val) => _oralBodyCare = val;

  bool hasOralBodyCare() => _oralBodyCare != null;

  static PharmacyModelStruct fromMap(Map<String, dynamic> data) =>
      PharmacyModelStruct(
        id: castToType<int>(data['id']),
        image: data['image'] as String?,
        name: data['name'] as String?,
        subtext: data['subtext'] as String?,
        ml: data['ml'] as String?,
        price: data['price'] as String?,
        topPickes: data['topPickes'] as bool?,
        babyProducts: data['babyProducts'] as bool?,
        oralBodyCare: data['oralBodyCare'] as bool?,
      );

  static PharmacyModelStruct? maybeFromMap(dynamic data) => data is Map
      ? PharmacyModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'image': _image,
        'name': _name,
        'subtext': _subtext,
        'ml': _ml,
        'price': _price,
        'topPickes': _topPickes,
        'babyProducts': _babyProducts,
        'oralBodyCare': _oralBodyCare,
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
        'ml': serializeParam(
          _ml,
          ParamType.String,
        ),
        'price': serializeParam(
          _price,
          ParamType.String,
        ),
        'topPickes': serializeParam(
          _topPickes,
          ParamType.bool,
        ),
        'babyProducts': serializeParam(
          _babyProducts,
          ParamType.bool,
        ),
        'oralBodyCare': serializeParam(
          _oralBodyCare,
          ParamType.bool,
        ),
      }.withoutNulls;

  static PharmacyModelStruct fromSerializableMap(Map<String, dynamic> data) =>
      PharmacyModelStruct(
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
        ml: deserializeParam(
          data['ml'],
          ParamType.String,
          false,
        ),
        price: deserializeParam(
          data['price'],
          ParamType.String,
          false,
        ),
        topPickes: deserializeParam(
          data['topPickes'],
          ParamType.bool,
          false,
        ),
        babyProducts: deserializeParam(
          data['babyProducts'],
          ParamType.bool,
          false,
        ),
        oralBodyCare: deserializeParam(
          data['oralBodyCare'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'PharmacyModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PharmacyModelStruct &&
        id == other.id &&
        image == other.image &&
        name == other.name &&
        subtext == other.subtext &&
        ml == other.ml &&
        price == other.price &&
        topPickes == other.topPickes &&
        babyProducts == other.babyProducts &&
        oralBodyCare == other.oralBodyCare;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        image,
        name,
        subtext,
        ml,
        price,
        topPickes,
        babyProducts,
        oralBodyCare
      ]);
}

PharmacyModelStruct createPharmacyModelStruct({
  int? id,
  String? image,
  String? name,
  String? subtext,
  String? ml,
  String? price,
  bool? topPickes,
  bool? babyProducts,
  bool? oralBodyCare,
}) =>
    PharmacyModelStruct(
      id: id,
      image: image,
      name: name,
      subtext: subtext,
      ml: ml,
      price: price,
      topPickes: topPickes,
      babyProducts: babyProducts,
      oralBodyCare: oralBodyCare,
    );
