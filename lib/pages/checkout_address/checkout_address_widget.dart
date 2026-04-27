import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/services/firestore_service.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'checkout_address_model.dart';
export 'checkout_address_model.dart';

class CheckoutAddressWidget extends StatefulWidget {
  const CheckoutAddressWidget({
    super.key,
    this.cartItems,
    this.total,
  });

  /// JSON-encoded list of cart items passed via query params
  final String? cartItems;
  final String? total;

  static String routeName = 'CheckoutAddress';
  static String routePath = '/checkoutAddress';

  @override
  State<CheckoutAddressWidget> createState() => _CheckoutAddressWidgetState();
}

class _CheckoutAddressWidgetState extends State<CheckoutAddressWidget> {
  late CheckoutAddressModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final _formKey = GlobalKey<FormState>();

  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _pincodeCtrl = TextEditingController();
  final _landmarkCtrl = TextEditingController();

  String _paymentMethod = 'Cash on Delivery';
  bool _placing = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CheckoutAddressModel());
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    _cityCtrl.dispose();
    _pincodeCtrl.dispose();
    _landmarkCtrl.dispose();
    _model.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _placing = true);

    try {
      final items = _parseCartItems();
      final totalAmount = double.tryParse(widget.total ?? '0') ?? 0;

      final fullAddress = '${_addressCtrl.text}, ${_cityCtrl.text} - ${_pincodeCtrl.text}'
          '${_landmarkCtrl.text.isNotEmpty ? ' (${_landmarkCtrl.text})' : ''}';

      final orderId = await FirestoreService.createOrder(
        items: items,
        totalAmount: totalAmount,
        deliveryAddress: fullAddress,
      );
      await FirestoreService.logActivity(
        type: 'order',
        title: 'Ordered ${items.length} medicines',
        subtitle: '₹${totalAmount.toStringAsFixed(0)} - $_paymentMethod',
      );

      if (!mounted) return;
      context.pushReplacementNamed(
        'OrderSuccess',
        queryParameters: {
          'orderId': orderId,
          'total': totalAmount.toStringAsFixed(0),
          'paymentMethod': _paymentMethod,
        },
      );
    } catch (e) {
      setState(() => _placing = false);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not place order: $e')),
      );
    }
  }

  List<Map<String, dynamic>> _parseCartItems() {
    try {
      if (widget.cartItems == null) return [];
      // Simple format: "name1|qty1|price1;name2|qty2|price2"
      final parts = widget.cartItems!.split(';');
      return parts.where((p) => p.isNotEmpty).map((p) {
        final fields = p.split('|');
        return {
          'name': fields.length > 0 ? Uri.decodeComponent(fields[0]) : '',
          'quantity': int.tryParse(fields.length > 1 ? fields[1] : '1') ?? 1,
          'price': double.tryParse(fields.length > 2 ? fields[2] : '0') ?? 0,
        };
      }).toList();
    } catch (_) {
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = double.tryParse(widget.total ?? '0') ?? 0;
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          automaticallyImplyLeading: false,
          leading: InkWell(
            onTap: () => context.pop(),
            child: Icon(Icons.arrow_back_ios_new_rounded,
                color: FlutterFlowTheme.of(context).primaryText, size: 24),
          ),
          title: Text('Delivery & Payment',
              style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: FlutterFlowTheme.of(context).primaryText)),
          elevation: 0,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Summary card
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFFE8F8F5), Color(0xFFD1F2EB)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.shopping_bag_outlined,
                            color: Color(0xFF16A085), size: 28),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Order Total',
                                  style: GoogleFonts.inter(
                                      fontSize: 11, color: Color(0xFF0E6655))),
                              Text('₹${total.toStringAsFixed(0)}',
                                  style: GoogleFonts.inter(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF0E6655))),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  _sectionLabel('Delivery Address'),
                  SizedBox(height: 10),
                  _textField(_nameCtrl, 'Full Name', Icons.person_outline),
                  SizedBox(height: 10),
                  _textField(_phoneCtrl, 'Phone Number', Icons.phone_outlined,
                      keyboardType: TextInputType.phone),
                  SizedBox(height: 10),
                  _textField(_addressCtrl, 'Address (House, Street)',
                      Icons.home_outlined,
                      maxLines: 2),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _textField(_cityCtrl, 'City',
                            Icons.location_city_outlined),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: _textField(_pincodeCtrl, 'Pincode',
                            Icons.pin_drop_outlined,
                            keyboardType: TextInputType.number),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  _textField(_landmarkCtrl, 'Landmark (optional)',
                      Icons.place_outlined,
                      required: false),

                  SizedBox(height: 24),
                  _sectionLabel('Payment Method'),
                  SizedBox(height: 10),
                  _paymentOption('Cash on Delivery', Icons.money_outlined,
                      'Pay when your order arrives'),
                  _paymentOptionDisabled('UPI', Icons.qr_code_outlined,
                      'Coming soon'),
                  _paymentOptionDisabled('Credit/Debit Card', Icons.credit_card_outlined,
                      'Coming soon'),

                  SizedBox(height: 24),
                  FFButtonWidget(
                    onPressed: _placing ? null : _placeOrder,
                    text: _placing
                        ? 'Placing order...'
                        : 'Place Order - ₹${total.toStringAsFixed(0)}',
                    icon: _placing
                        ? SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white))
                        : Icon(Icons.check_circle_outline,
                            size: 18, color: Colors.white),
                    options: FFButtonOptions(
                      width: double.infinity,
                      height: 52,
                      color: Color(0xFF16A085),
                      textStyle: GoogleFonts.inter(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 16),
                      borderRadius: BorderRadius.circular(12),
                      elevation: 0,
                    ),
                  ),
                  SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Text(text,
        style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: FlutterFlowTheme.of(context).primaryText));
  }

  Widget _textField(TextEditingController ctrl, String label, IconData icon,
      {TextInputType? keyboardType, int maxLines = 1, bool required = true}) {
    return TextFormField(
      controller: ctrl,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: GoogleFonts.inter(
          fontSize: 14, color: FlutterFlowTheme.of(context).primaryText),
      validator: required
          ? (v) => (v == null || v.trim().isEmpty) ? '$label required' : null
          : null,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon,
            size: 20, color: FlutterFlowTheme.of(context).secondaryText),
        labelStyle: GoogleFonts.inter(
            fontSize: 13, color: FlutterFlowTheme.of(context).secondaryText),
        filled: true,
        fillColor: FlutterFlowTheme.of(context).secondaryBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: FlutterFlowTheme.of(context).alternate),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: FlutterFlowTheme.of(context).alternate),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Color(0xFF16A085), width: 2),
        ),
      ),
    );
  }

  Widget _paymentOption(String value, IconData icon, String subtitle) {
    final selected = _paymentMethod == value;
    return InkWell(
      onTap: () => setState(() => _paymentMethod = value),
      borderRadius: BorderRadius.circular(10),
      child: Container(
        margin: EdgeInsets.only(bottom: 8),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected
                ? Color(0xFF16A085)
                : FlutterFlowTheme.of(context).alternate,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon,
                size: 24,
                color: selected
                    ? Color(0xFF16A085)
                    : FlutterFlowTheme.of(context).secondaryText),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value,
                      style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: FlutterFlowTheme.of(context).primaryText)),
                  Text(subtitle,
                      style: GoogleFonts.inter(
                          fontSize: 11,
                          color: FlutterFlowTheme.of(context).secondaryText)),
                ],
              ),
            ),
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: selected ? Color(0xFF16A085) : Colors.grey,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  Widget _paymentOptionDisabled(String value, IconData icon, String subtitle) {
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$value is coming soon. For now, please use Cash on Delivery.'),
            duration: Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      borderRadius: BorderRadius.circular(10),
      child: Container(
        margin: EdgeInsets.only(bottom: 8),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground.withOpacity(0.5),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: FlutterFlowTheme.of(context).alternate,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 24, color: Colors.grey[500]),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value,
                      style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey[600])),
                  Text(subtitle,
                      style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFFE67E22))),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: Color(0xFFE67E22).withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text('Soon',
                  style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFE67E22))),
            ),
          ],
        ),
      ),
    );
  }
}
