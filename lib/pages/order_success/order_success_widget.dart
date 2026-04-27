import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'order_success_model.dart';
export 'order_success_model.dart';

class OrderSuccessWidget extends StatefulWidget {
  const OrderSuccessWidget({
    super.key,
    this.orderId,
    this.total,
    this.paymentMethod,
  });

  final String? orderId;
  final String? total;
  final String? paymentMethod;

  static String routeName = 'OrderSuccess';
  static String routePath = '/orderSuccess';

  @override
  State<OrderSuccessWidget> createState() => _OrderSuccessWidgetState();
}

class _OrderSuccessWidgetState extends State<OrderSuccessWidget> {
  late OrderSuccessModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OrderSuccessModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shortId = widget.orderId != null && widget.orderId!.length > 8
        ? widget.orderId!.substring(0, 8).toUpperCase()
        : (widget.orderId ?? '').toUpperCase();

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFE8F8F5),
                ),
                child: Icon(Icons.check_circle,
                    size: 80, color: Color(0xFF27AE60)),
              ),
              SizedBox(height: 24),
              Text('Order Placed!',
                  style: GoogleFonts.inter(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: FlutterFlowTheme.of(context).primaryText)),
              SizedBox(height: 10),
              Text(
                  'Your order has been successfully placed and will be delivered soon.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                      fontSize: 14,
                      color: FlutterFlowTheme.of(context).secondaryText)),
              SizedBox(height: 28),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: FlutterFlowTheme.of(context).alternate),
                ),
                child: Column(
                  children: [
                    _row('Order ID', '#$shortId', mono: true),
                    SizedBox(height: 10),
                    _row('Amount', '₹${widget.total ?? "0"}'),
                    SizedBox(height: 10),
                    _row('Payment', widget.paymentMethod ?? 'Cash on Delivery'),
                    SizedBox(height: 10),
                    _row('Status', 'Processing', color: Color(0xFFF39C12)),
                  ],
                ),
              ),
              SizedBox(height: 24),
              FFButtonWidget(
                onPressed: () {
                  context.pushNamed(MyOderWidget.routeName);
                },
                text: 'View My Orders',
                icon: Icon(Icons.receipt_long_outlined,
                    size: 18, color: Colors.white),
                options: FFButtonOptions(
                  width: double.infinity,
                  height: 52,
                  color: Color(0xFF16A085),
                  textStyle: GoogleFonts.inter(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 15),
                  borderRadius: BorderRadius.circular(12),
                  elevation: 0,
                ),
              ),
              SizedBox(height: 10),
              OutlinedButton(
                onPressed: () {
                  context.goNamed(HomeMainPageWidget.routeName);
                },
                style: OutlinedButton.styleFrom(
                  minimumSize: Size(double.infinity, 48),
                  foregroundColor: FlutterFlowTheme.of(context).primaryText,
                  side: BorderSide(color: FlutterFlowTheme.of(context).alternate),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text('Continue Shopping',
                    style: GoogleFonts.inter(fontWeight: FontWeight.w500)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value, {Color? color, bool mono = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: GoogleFonts.inter(
                fontSize: 13,
                color: FlutterFlowTheme.of(context).secondaryText)),
        Text(value,
            style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color ?? FlutterFlowTheme.of(context).primaryText)),
      ],
    );
  }
}
