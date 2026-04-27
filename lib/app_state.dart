import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _isLogin = prefs.getBool('ff_isLogin') ?? _isLogin;
    });
    _safeInit(() {
      _isintro = prefs.getBool('ff_isintro') ?? _isintro;
    });
    _safeInit(() {
      _currentPassword =
          prefs.getString('ff_currentPassword') ?? _currentPassword;
    });
    _safeInit(() {
      _showBanner = prefs.getBool('ff_showBanner') ?? _showBanner;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  bool _isLogin = false;
  bool get isLogin => _isLogin;
  set isLogin(bool value) {
    _isLogin = value;
    prefs.setBool('ff_isLogin', value);
  }

  bool _isintro = false;
  bool get isintro => _isintro;
  set isintro(bool value) {
    _isintro = value;
    prefs.setBool('ff_isintro', value);
  }

  List<IntroModelStruct> _introList = [
    IntroModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/lhj3ucovh08m/on-1.png\",\"name\":\"Your Smart Personal Health & Wellness Companion.\",\"subtext\":\"Stay connected to your health journey with smart tracking, medication reminders, and daily wellness insights.\"}')),
    IntroModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/8b86r5fwajlo/on-2.png\",\"name\":\"Track Your Habits, Improve Your Lifestyle, and Thrive.\",\"subtext\":\"Monitor your sleep, hydration, fitness, and mood all in one place our intelligent assistant helps you build.\"}')),
    IntroModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/1felqym080q0/on-3.png\",\"name\":\"Get Instant Guidance from Certified Health Experts.\",\"subtext\":\"Receive personalized advice and care tailored to your body, mind, and wellness coaches anytime.\"}'))
  ];
  List<IntroModelStruct> get introList => _introList;
  set introList(List<IntroModelStruct> value) {
    _introList = value;
  }

  void addToIntroList(IntroModelStruct value) {
    introList.add(value);
  }

  void removeFromIntroList(IntroModelStruct value) {
    introList.remove(value);
  }

  void removeAtIndexFromIntroList(int index) {
    introList.removeAt(index);
  }

  void updateIntroListAtIndex(
    int index,
    IntroModelStruct Function(IntroModelStruct) updateFn,
  ) {
    introList[index] = updateFn(_introList[index]);
  }

  void insertAtIndexInIntroList(int index, IntroModelStruct value) {
    introList.insert(index, value);
  }

  List<String> _banner = [
    'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/51zvldfpdkh1/banner-1.png',
    'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/vioeclzj4ab4/banner-2.png'
  ];
  List<String> get banner => _banner;
  set banner(List<String> value) {
    _banner = value;
  }

  void addToBanner(String value) {
    banner.add(value);
  }

  void removeFromBanner(String value) {
    banner.remove(value);
  }

  void removeAtIndexFromBanner(int index) {
    banner.removeAt(index);
  }

  void updateBannerAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    banner[index] = updateFn(_banner[index]);
  }

  void insertAtIndexInBanner(int index, String value) {
    banner.insert(index, value);
  }

  int _pageindex = 0;
  int get pageindex => _pageindex;
  set pageindex(int value) {
    _pageindex = value;
  }

  int _HomePageIndex = 0;
  int get HomePageIndex => _HomePageIndex;
  set HomePageIndex(int value) {
    _HomePageIndex = value;
  }

  List<DoctorListStruct> _DoctorList = [
    DoctorListStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"0\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/h9m9a0940h1i/D1.png\",\"Dermatologist\":\"Dermatologist \",\"DrName\":\"Dr. Victoria Lianne\",\"Corse\":\"MBBS, Diploma (Dermatology), MCPS FCPS\",\"price\":\"\$160\"}')),
    DoctorListStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"1\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/3203iz5et24l/D2.png\",\"Dermatologist\":\"Dermatologist \",\"DrName\":\"Dr. Alex Same\",\"Corse\":\"MBBS, (Dermatology), DCH – Dermatologist\",\"price\":\"\$160\"}')),
    DoctorListStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"2\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/y72we9istl4n/D3.png\",\"Dermatologist\":\"Dermatologist\",\"DrName\":\" Dr. Ariana Belle jr\",\"Corse\":\"MBBS, MS (Ophthalmology), DNB – Eye Specialist\",\"price\":\"\$160\"}')),
    DoctorListStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"3\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/9yi10dpstasd/D4.png\",\"Dermatologist\":\"Dermatologist\",\"DrName\":\" Dr. Elara Vivienne\",\"Corse\":\"MBBS, Diploma (Dermatology), MCPS FCPS\",\"price\":\"\$160\"}'))
  ];
  List<DoctorListStruct> get DoctorList => _DoctorList;
  set DoctorList(List<DoctorListStruct> value) {
    _DoctorList = value;
  }

  void addToDoctorList(DoctorListStruct value) {
    DoctorList.add(value);
  }

  void removeFromDoctorList(DoctorListStruct value) {
    DoctorList.remove(value);
  }

  void removeAtIndexFromDoctorList(int index) {
    DoctorList.removeAt(index);
  }

  void updateDoctorListAtIndex(
    int index,
    DoctorListStruct Function(DoctorListStruct) updateFn,
  ) {
    DoctorList[index] = updateFn(_DoctorList[index]);
  }

  void insertAtIndexInDoctorList(int index, DoctorListStruct value) {
    DoctorList.insert(index, value);
  }

  List<AiStruct> _AiList = [
    AiStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/jvexse05wtr1/Fever.png\",\"name\":\"Fever\"}')),
    AiStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/dclj933a6hd0/Fatigue.png\",\"name\":\"Fatigue\"}')),
    AiStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/nuin3mjx02en/Shortness_of_Breath.png\",\"name\":\"Shortness of Breath\"}')),
    AiStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/rpsqmkdyvhut/Skin_Rash.png\",\"name\":\"Skin Rash\"}')),
    AiStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/7kh2z12kwlr9/Nausea.png\",\"name\":\"Nausea\"}'))
  ];
  List<AiStruct> get AiList => _AiList;
  set AiList(List<AiStruct> value) {
    _AiList = value;
  }

  void addToAiList(AiStruct value) {
    AiList.add(value);
  }

  void removeFromAiList(AiStruct value) {
    AiList.remove(value);
  }

  void removeAtIndexFromAiList(int index) {
    AiList.removeAt(index);
  }

  void updateAiListAtIndex(
    int index,
    AiStruct Function(AiStruct) updateFn,
  ) {
    AiList[index] = updateFn(_AiList[index]);
  }

  void insertAtIndexInAiList(int index, AiStruct value) {
    AiList.insert(index, value);
  }

  List<PharmacyModelStruct> _PharmacyList = [
    PharmacyModelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"0\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/nx4m7qplqyku/p1.png\",\"name\":\"Immunity support\",\"subtext\":\"Vitamin C + Zinc\",\"ml\":\"60 ml\",\"price\":\"\$120\",\"topPickes\":\"true\",\"babyProducts\":\"false\",\"oralBodyCare\":\"false\"}')),
    PharmacyModelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"1\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/for78zestrqi/p2.png\",\"name\":\"Amoxicillin 250mg\",\"subtext\":\"Antibiotic\",\"ml\":\"\\n60 ml\",\"price\":\"\$120\",\"topPickes\":\"true\",\"babyProducts\":\"false\",\"oralBodyCare\":\"false\"}')),
    PharmacyModelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"2\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/ra16jhyupvhe/p3.png\",\"name\":\"Lactogen 2 \",\"subtext\":\"Milk Powder\",\"ml\":\"350 gm\",\"price\":\"\$120\",\"topPickes\":\"false\",\"babyProducts\":\"true\",\"oralBodyCare\":\"false\"}')),
    PharmacyModelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"3\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/mwgciav8tv0s/p4.png\",\"name\":\"Cerelac Stage 1\",\"subtext\":\"Milk Powder\",\"ml\":\"500 ml\",\"price\":\"\$120\",\"topPickes\":\"false\",\"babyProducts\":\"true\",\"oralBodyCare\":\"false\"}')),
    PharmacyModelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"4\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/e326n65djoig/p5.png\",\"name\":\"Mediplus DS\",\"subtext\":\"Tooth paste\",\"ml\":\"60 ml\",\"price\":\"\$120\",\"topPickes\":\"false\",\"babyProducts\":\"false\",\"oralBodyCare\":\"true\"}')),
    PharmacyModelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"5\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/64l9vdcuns0o/p6.png\",\"name\":\"Flossing Stick\",\"subtext\":\"Dental floss\",\"ml\":\"60 pc\",\"price\":\"\$120\",\"topPickes\":\"false\",\"babyProducts\":\"false\",\"oralBodyCare\":\"true\"}'))
  ];
  List<PharmacyModelStruct> get PharmacyList => _PharmacyList;
  set PharmacyList(List<PharmacyModelStruct> value) {
    _PharmacyList = value;
  }

  void addToPharmacyList(PharmacyModelStruct value) {
    PharmacyList.add(value);
  }

  void removeFromPharmacyList(PharmacyModelStruct value) {
    PharmacyList.remove(value);
  }

  void removeAtIndexFromPharmacyList(int index) {
    PharmacyList.removeAt(index);
  }

  void updatePharmacyListAtIndex(
    int index,
    PharmacyModelStruct Function(PharmacyModelStruct) updateFn,
  ) {
    PharmacyList[index] = updateFn(_PharmacyList[index]);
  }

  void insertAtIndexInPharmacyList(int index, PharmacyModelStruct value) {
    PharmacyList.insert(index, value);
  }

  List<DiagnosticModelStruct> _DiagnosticList = [
    DiagnosticModelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"0\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/se1iomkb81fq/D1.png\",\"name\":\"Complete Blood Count (CBC)\",\"subtext\":\"Popular Diagnostic\",\"price\":\"\$200\",\"GeneralHealthCheckups\":\"true\",\"Blood-RelatedTests\":\"false\",\"SpecializedTests\":\"false\"}')),
    DiagnosticModelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"1\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/0vno32fya17z/2d.png\",\"name\":\"Erythrocyte Sedimentation\",\"subtext\":\"Popular Diagnostic\",\"price\":\"\$200\",\"GeneralHealthCheckups\":\"true\",\"Blood-RelatedTests\":\"false\",\"SpecializedTests\":\"false\"}')),
    DiagnosticModelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"2\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/d2f0jzcd3dke/3d.png\",\"name\":\"Liver Function Test -(LFT)\",\"subtext\":\"Popular Diagnostic\",\"price\":\"\$200\",\"GeneralHealthCheckups\":\"true\",\"Blood-RelatedTests\":\"false\",\"SpecializedTests\":\"false\"}')),
    DiagnosticModelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"3\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/rh1cfqcuc5ri/4d.png\",\"name\":\"idney Function Test (KFT / RFT)\",\"subtext\":\"Popular Diagnostic\",\"price\":\"\$200\",\"GeneralHealthCheckups\":\"true\",\"Blood-RelatedTests\":\"false\",\"SpecializedTests\":\"false\"}')),
    DiagnosticModelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"4\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/680y5fhy80lq/D5.png\",\"name\":\"Coagulation Profile (PT, aPTT, INR)\",\"subtext\":\"Popular Diagnostic\",\"price\":\"\$200\",\"GeneralHealthCheckups\":\"false\",\"Blood-RelatedTests\":\"true\",\"SpecializedTests\":\"false\"}')),
    DiagnosticModelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"5\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/00mi0k0kcnmh/D6.png\",\"name\":\"Peripheral Blood Smear (PBS)\",\"subtext\":\"Popular Diagnostic\",\"price\":\"\$200\",\"GeneralHealthCheckups\":\"false\",\"Blood-RelatedTests\":\"true\",\"SpecializedTests\":\"false\"}')),
    DiagnosticModelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"6\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/cvo05n15xk2s/D7.png\",\"name\":\"ECG & Echocardiogram\",\"subtext\":\"Popular Diagnostic \",\"price\":\"\$200\",\"GeneralHealthCheckups\":\"false\",\"Blood-RelatedTests\":\"true\",\"SpecializedTests\":\"false\"}')),
    DiagnosticModelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"7\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/xabcstz3u6gi/D8.png\",\"name\":\"Electrolytes (Na, K, Cl, Ca, Mg)\",\"subtext\":\"Popular Diagnostic \",\"price\":\"\$200\",\"GeneralHealthCheckups\":\"false\",\"Blood-RelatedTests\":\"true\",\"SpecializedTests\":\"false\"}')),
    DiagnosticModelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"8\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/q4e43zfguy3g/D9.png\",\"name\":\"Hemoglobin (Hb) & Hematocrit (PCV)\",\"subtext\":\"Popular Diagnostic\",\"price\":\"\$200\",\"GeneralHealthCheckups\":\"false\",\"Blood-RelatedTests\":\"false\",\"SpecializedTests\":\"true\"}')),
    DiagnosticModelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"9\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/10adx9cfap7x/D10.png\",\"name\":\"Blood Grouping & Rh Typing\",\"subtext\":\"Popular Diagnostic \\r\",\"price\":\"\$200\",\"GeneralHealthCheckups\":\"false\",\"Blood-RelatedTests\":\"false\",\"SpecializedTests\":\"true\"}'))
  ];
  List<DiagnosticModelStruct> get DiagnosticList => _DiagnosticList;
  set DiagnosticList(List<DiagnosticModelStruct> value) {
    _DiagnosticList = value;
  }

  void addToDiagnosticList(DiagnosticModelStruct value) {
    DiagnosticList.add(value);
  }

  void removeFromDiagnosticList(DiagnosticModelStruct value) {
    DiagnosticList.remove(value);
  }

  void removeAtIndexFromDiagnosticList(int index) {
    DiagnosticList.removeAt(index);
  }

  void updateDiagnosticListAtIndex(
    int index,
    DiagnosticModelStruct Function(DiagnosticModelStruct) updateFn,
  ) {
    DiagnosticList[index] = updateFn(_DiagnosticList[index]);
  }

  void insertAtIndexInDiagnosticList(int index, DiagnosticModelStruct value) {
    DiagnosticList.insert(index, value);
  }

  List<AiStruct> _ExploreDoctorsNearYou = [
    AiStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/gsacy8gm5inp/N1.png\",\"name\":\"Physician\"}')),
    AiStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/0mzf8p3d3cyn/N2.png\",\"name\":\"Pediatric\"}')),
    AiStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/1a6iuwtyezem/N3.png\",\"name\":\"Gynae & obs\"}')),
    AiStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/1qih18hxuod5/N4.png\",\"name\":\"Dermatology\"}')),
    AiStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/uz2dl77kbhip/N5.png\",\"name\":\"Endocrinology\"}')),
    AiStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/healthcare-wellness-assistant-mobile-app-3jjfq5/assets/eti2ldhrpmnj/N6.png\",\"name\":\"More\"}'))
  ];
  List<AiStruct> get ExploreDoctorsNearYou => _ExploreDoctorsNearYou;
  set ExploreDoctorsNearYou(List<AiStruct> value) {
    _ExploreDoctorsNearYou = value;
  }

  void addToExploreDoctorsNearYou(AiStruct value) {
    ExploreDoctorsNearYou.add(value);
  }

  void removeFromExploreDoctorsNearYou(AiStruct value) {
    ExploreDoctorsNearYou.remove(value);
  }

  void removeAtIndexFromExploreDoctorsNearYou(int index) {
    ExploreDoctorsNearYou.removeAt(index);
  }

  void updateExploreDoctorsNearYouAtIndex(
    int index,
    AiStruct Function(AiStruct) updateFn,
  ) {
    ExploreDoctorsNearYou[index] = updateFn(_ExploreDoctorsNearYou[index]);
  }

  void insertAtIndexInExploreDoctorsNearYou(int index, AiStruct value) {
    ExploreDoctorsNearYou.insert(index, value);
  }

  String _currentPassword = '';
  String get currentPassword => _currentPassword;
  set currentPassword(String value) {
    _currentPassword = value;
    prefs.setString('ff_currentPassword', value);
  }

  bool _showBanner = true;
  bool get showBanner => _showBanner;
  set showBanner(bool value) {
    _showBanner = value;
    prefs.setBool('ff_showBanner', value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
