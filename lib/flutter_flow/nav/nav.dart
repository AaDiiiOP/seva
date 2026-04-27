import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

import '/backend/schema/structs/index.dart';

import '/main.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'serialization_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  bool showSplashImage = true;

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => SplashScreenWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => SplashScreenWidget(),
        ),
        FFRoute(
          name: SplashScreenWidget.routeName,
          path: SplashScreenWidget.routePath,
          builder: (context, params) => SplashScreenWidget(),
        ),
        FFRoute(
          name: SignInWidget.routeName,
          path: SignInWidget.routePath,
          builder: (context, params) => SignInWidget(
            isinner: params.getParam(
              'isinner',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: ForgetPasswordWidget.routeName,
          path: ForgetPasswordWidget.routePath,
          builder: (context, params) => ForgetPasswordWidget(),
        ),
        FFRoute(
          name: VerificationCodeWidget.routeName,
          path: VerificationCodeWidget.routePath,
          builder: (context, params) => VerificationCodeWidget(
            email: params.getParam(
              'email',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: CreateNewPasswordWidget.routeName,
          path: CreateNewPasswordWidget.routePath,
          builder: (context, params) => CreateNewPasswordWidget(),
        ),
        FFRoute(
          name: SignUpWidget.routeName,
          path: SignUpWidget.routePath,
          builder: (context, params) => SignUpWidget(
            isinner: params.getParam(
              'isinner',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: PersonalizationSetupWidget.routeName,
          path: PersonalizationSetupWidget.routePath,
          builder: (context, params) => PersonalizationSetupWidget(),
        ),
        FFRoute(
          name: HomeMainPageWidget.routeName,
          path: HomeMainPageWidget.routePath,
          builder: (context, params) => HomeMainPageWidget(),
        ),
        FFRoute(
          name: DemoPageWidget.routeName,
          path: DemoPageWidget.routePath,
          builder: (context, params) => DemoPageWidget(),
        ),
        FFRoute(
          name: SearchPageWidget.routeName,
          path: SearchPageWidget.routePath,
          builder: (context, params) => SearchPageWidget(),
        ),
        FFRoute(
          name: NotificationWidget.routeName,
          path: NotificationWidget.routePath,
          builder: (context, params) => NotificationWidget(),
        ),
        FFRoute(
          name: AiWidget.routeName,
          path: AiWidget.routePath,
          builder: (context, params) => AiWidget(),
        ),
        FFRoute(
          name: AiChatWidget.routeName,
          path: AiChatWidget.routePath,
          builder: (context, params) => AiChatWidget(),
        ),
        FFRoute(
          name: AiChatCountineWidget.routeName,
          path: AiChatCountineWidget.routePath,
          builder: (context, params) => AiChatCountineWidget(),
        ),
        FFRoute(
          name: AISymptomCheckerWidget.routeName,
          path: AISymptomCheckerWidget.routePath,
          builder: (context, params) => AISymptomCheckerWidget(),
        ),
        FFRoute(
          name: AISymptomChecker4Widget.routeName,
          path: AISymptomChecker4Widget.routePath,
          builder: (context, params) => AISymptomChecker4Widget(),
        ),
        FFRoute(
          name: AISymptomCheckerDoctorWidget.routeName,
          path: AISymptomCheckerDoctorWidget.routePath,
          builder: (context, params) => AISymptomCheckerDoctorWidget(),
        ),
        FFRoute(
          name: PharmacyDetailPageWidget.routeName,
          path: PharmacyDetailPageWidget.routePath,
          builder: (context, params) => PharmacyDetailPageWidget(
            img: params.getParam(
              'img',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: CartWidget.routeName,
          path: CartWidget.routePath,
          builder: (context, params) => CartWidget(),
        ),
        FFRoute(
          name: AddDeliveryAddressWidget.routeName,
          path: AddDeliveryAddressWidget.routePath,
          builder: (context, params) => AddDeliveryAddressWidget(),
        ),
        FFRoute(
          name: CartAddressWidget.routeName,
          path: CartAddressWidget.routePath,
          builder: (context, params) => CartAddressWidget(),
        ),
        FFRoute(
          name: PaymentWidget.routeName,
          path: PaymentWidget.routePath,
          builder: (context, params) => PaymentWidget(),
        ),
        FFRoute(
          name: CardAddedsaveWidget.routeName,
          path: CardAddedsaveWidget.routePath,
          builder: (context, params) => CardAddedsaveWidget(),
        ),
        FFRoute(
          name: CartPaymentWidget.routeName,
          path: CartPaymentWidget.routePath,
          builder: (context, params) => CartPaymentWidget(),
        ),
        FFRoute(
          name: DiagnosticCartWidget.routeName,
          path: DiagnosticCartWidget.routePath,
          builder: (context, params) => DiagnosticCartWidget(),
        ),
        FFRoute(
          name: SelectLocationWidget.routeName,
          path: SelectLocationWidget.routePath,
          builder: (context, params) => SelectLocationWidget(),
        ),
        FFRoute(
          name: AddLocationWidget.routeName,
          path: AddLocationWidget.routePath,
          builder: (context, params) => AddLocationWidget(),
        ),
        FFRoute(
          name: DiagnosticCartaddWidget.routeName,
          path: DiagnosticCartaddWidget.routePath,
          builder: (context, params) => DiagnosticCartaddWidget(),
        ),
        FFRoute(
          name: SelectpaymentmethodWidget.routeName,
          path: SelectpaymentmethodWidget.routePath,
          builder: (context, params) => SelectpaymentmethodWidget(),
        ),
        FFRoute(
          name: DoctorProfileWidget.routeName,
          path: DoctorProfileWidget.routePath,
          builder: (context, params) => DoctorProfileWidget(),
        ),
        FFRoute(
          name: ChooseVisitTypeWidget.routeName,
          path: ChooseVisitTypeWidget.routePath,
          builder: (context, params) => ChooseVisitTypeWidget(),
        ),
        FFRoute(
          name: PaymentDoctersWidget.routeName,
          path: PaymentDoctersWidget.routePath,
          builder: (context, params) => PaymentDoctersWidget(),
        ),
        FFRoute(
          name: OnbodyWidget.routeName,
          path: OnbodyWidget.routePath,
          builder: (context, params) => OnbodyWidget(),
        ),
        FFRoute(
          name: TopPicksWidget.routeName,
          path: TopPicksWidget.routePath,
          builder: (context, params) => TopPicksWidget(),
        ),
        FFRoute(
          name: BabyProductsWidget.routeName,
          path: BabyProductsWidget.routePath,
          builder: (context, params) => BabyProductsWidget(),
        ),
        FFRoute(
          name: OralBodyCareWidget.routeName,
          path: OralBodyCareWidget.routePath,
          builder: (context, params) => OralBodyCareWidget(),
        ),
        FFRoute(
          name: GeneralHealthCheckupsWidget.routeName,
          path: GeneralHealthCheckupsWidget.routePath,
          builder: (context, params) => GeneralHealthCheckupsWidget(),
        ),
        FFRoute(
          name: BloodRelatedTestsWidget.routeName,
          path: BloodRelatedTestsWidget.routePath,
          builder: (context, params) => BloodRelatedTestsWidget(),
        ),
        FFRoute(
          name: SpecializedTestsWidget.routeName,
          path: SpecializedTestsWidget.routePath,
          builder: (context, params) => SpecializedTestsWidget(),
        ),
        FFRoute(
          name: AvailableDoctorWidget.routeName,
          path: AvailableDoctorWidget.routePath,
          builder: (context, params) => AvailableDoctorWidget(),
        ),
        FFRoute(
          name: MyappointmentWidget.routeName,
          path: MyappointmentWidget.routePath,
          builder: (context, params) => MyappointmentWidget(),
        ),
        FFRoute(
          name: RemindersWidget.routeName,
          path: RemindersWidget.routePath,
          builder: (context, params) => RemindersWidget(),
        ),
        FFRoute(
          name: CreateReminderWidget.routeName,
          path: CreateReminderWidget.routePath,
          builder: (context, params) => CreateReminderWidget(),
        ),
        FFRoute(
          name: FinalStepsWidget.routeName,
          path: FinalStepsWidget.routePath,
          builder: (context, params) => FinalStepsWidget(),
        ),
        FFRoute(
          name: FinalStepsfillWidget.routeName,
          path: FinalStepsfillWidget.routePath,
          builder: (context, params) => FinalStepsfillWidget(),
        ),
        FFRoute(
          name: SetReminderWidget.routeName,
          path: SetReminderWidget.routePath,
          builder: (context, params) => SetReminderWidget(),
        ),
        FFRoute(
          name: CreateRemindersWidget.routeName,
          path: CreateRemindersWidget.routePath,
          builder: (context, params) => CreateRemindersWidget(),
        ),
        FFRoute(
          name: MyOderWidget.routeName,
          path: MyOderWidget.routePath,
          builder: (context, params) => MyOderWidget(),
        ),
        FFRoute(
          name: TransectionHistoryWidget.routeName,
          path: TransectionHistoryWidget.routePath,
          builder: (context, params) => TransectionHistoryWidget(),
        ),
        FFRoute(
          name: PrescriptionWidget.routeName,
          path: PrescriptionWidget.routePath,
          builder: (context, params) => PrescriptionWidget(),
        ),
        FFRoute(
          name: ValidPrescriptionGuideWidget.routeName,
          path: ValidPrescriptionGuideWidget.routePath,
          builder: (context, params) => ValidPrescriptionGuideWidget(),
        ),
        FFRoute(
          name: AddPrescriptionWidget.routeName,
          path: AddPrescriptionWidget.routePath,
          builder: (context, params) => AddPrescriptionWidget(),
        ),
        FFRoute(
          name: TermsConditionsWidget.routeName,
          path: TermsConditionsWidget.routePath,
          builder: (context, params) => TermsConditionsWidget(),
        ),
        FFRoute(
          name: SettingsWidget.routeName,
          path: SettingsWidget.routePath,
          builder: (context, params) => SettingsWidget(),
        ),
        FFRoute(
          name: ChangePasswordWidget.routeName,
          path: ChangePasswordWidget.routePath,
          builder: (context, params) => ChangePasswordWidget(),
        ),
        FFRoute(
          name: SupportFeedbackWidget.routeName,
          path: SupportFeedbackWidget.routePath,
          builder: (context, params) => SupportFeedbackWidget(),
        ),
        FFRoute(
          name: ExploreDoctorsWidget.routeName,
          path: ExploreDoctorsWidget.routePath,
          builder: (context, params) => ExploreDoctorsWidget(),
        ),
        FFRoute(
          name: FaqWidget.routeName,
          path: FaqWidget.routePath,
          builder: (context, params) => FaqWidget(),
        ),
        FFRoute(
          name: ReportsBugsWidget.routeName,
          path: ReportsBugsWidget.routePath,
          builder: (context, params) => ReportsBugsWidget(),
        ),
        FFRoute(
          name: SupportAssistanceWidget.routeName,
          path: SupportAssistanceWidget.routePath,
          builder: (context, params) => SupportAssistanceWidget(),
        ),
        FFRoute(
          name: AboutusWidget.routeName,
          path: AboutusWidget.routePath,
          builder: (context, params) => AboutusWidget(),
        ),
        FFRoute(
          name: ProfileWidget.routeName,
          path: ProfileWidget.routePath,
          builder: (context, params) => ProfileWidget(),
        ),
        FFRoute(
          name: EditProfileWidget.routeName,
          path: EditProfileWidget.routePath,
          builder: (context, params) => EditProfileWidget(),
        ),
        FFRoute(
          name: ExploreWidget.routeName,
          path: ExploreWidget.routePath,
          builder: (context, params) => ExploreWidget(),
        ),
        FFRoute(
          name: EploreallWidget.routeName,
          path: EploreallWidget.routePath,
          builder: (context, params) => EploreallWidget(
            title: params.getParam(
              'title',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: SafePulseWidget.routeName,
          path: SafePulseWidget.routePath,
          builder: (context, params) => SafePulseWidget(),
        ),
        FFRoute(
          name: SafePulseSetupWidget.routeName,
          path: SafePulseSetupWidget.routePath,
          builder: (context, params) => SafePulseSetupWidget(),
        ),
        FFRoute(
          name: PrescriptionReaderWidget.routeName,
          path: PrescriptionReaderWidget.routePath,
          builder: (context, params) => PrescriptionReaderWidget(),
        ),
        FFRoute(
          name: InsuranceFinderWidget.routeName,
          path: InsuranceFinderWidget.routePath,
          builder: (context, params) => InsuranceFinderWidget(),
        ),
        FFRoute(
          name: MedicineStoreWidget.routeName,
          path: MedicineStoreWidget.routePath,
          builder: (context, params) => MedicineStoreWidget(),
        ),
        FFRoute(
          name: AiSymptomResultWidget.routeName,
          path: AiSymptomResultWidget.routePath,
          builder: (context, params) => AiSymptomResultWidget(
            symptoms: params.getParam(
              'symptoms',
              ParamType.String,
            ),
            age: params.getParam(
              'age',
              ParamType.String,
            ),
            gender: params.getParam(
              'gender',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: CheckoutAddressWidget.routeName,
          path: CheckoutAddressWidget.routePath,
          builder: (context, params) => CheckoutAddressWidget(
            cartItems: params.getParam(
              'cartItems',
              ParamType.String,
            ),
            total: params.getParam(
              'total',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: OrderSuccessWidget.routeName,
          path: OrderSuccessWidget.routePath,
          builder: (context, params) => OrderSuccessWidget(
            orderId: params.getParam(
              'orderId',
              ParamType.String,
            ),
            total: params.getParam(
              'total',
              ParamType.String,
            ),
            paymentMethod: params.getParam(
              'paymentMethod',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: OtpVerifyWidget.routeName,
          path: OtpVerifyWidget.routePath,
          builder: (context, params) => OtpVerifyWidget(
            email: params.getParam('email', ParamType.String),
            password: params.getParam('password', ParamType.String),
            fullName: params.getParam('fullName', ParamType.String),
            phone: params.getParam('phone', ParamType.String),
          ),
        ),
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  name: state.name,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(
                  key: state.pageKey, name: state.name, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
