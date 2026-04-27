import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/services/firestore_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'medicine_store_model.dart';
export 'medicine_store_model.dart';

class MedicineStoreWidget extends StatefulWidget {
  const MedicineStoreWidget({super.key});

  static String routeName = 'MedicineStore';
  static String routePath = '/medicineStore';

  @override
  State<MedicineStoreWidget> createState() => _MedicineStoreWidgetState();
}

class _MedicineStoreWidgetState extends State<MedicineStoreWidget> {
  late MedicineStoreModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  String _selectedCategory = 'All';
  final List<String> _categories = [
    'All',
    'Pain Relief',
    'Antibiotics',
    'Allergy',
    'Gastric',
    'Vitamins',
    'Diabetes',
    'Cardiac',
    'Essentials',
    'First Aid',
  ];

  final Map<String, int> _cart = {};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MedicineStoreModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  void _addToCart(MedicineItem m) {
    setState(() {
      _cart[m.id] = (_cart[m.id] ?? 0) + 1;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${m.name} added to cart'),
        duration: Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Color(0xFF16A085),
      ),
    );
  }

  int get _cartCount => _cart.values.fold(0, (a, b) => a + b);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        title: Text('Medicine Store',
            style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: FlutterFlowTheme.of(context).primaryText)),
        elevation: 0,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart_outlined,
                    color: FlutterFlowTheme.of(context).primaryText),
                onPressed: () => _showCart(),
              ),
              if (_cartCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Color(0xFFE74C3C),
                      shape: BoxShape.circle,
                    ),
                    child: Text('$_cartCount',
                        style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Category chips
          Container(
            height: 50,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              itemBuilder: (ctx, i) {
                final cat = _categories[i];
                final selected = cat == _selectedCategory;
                return Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(cat,
                        style: GoogleFonts.inter(
                            fontSize: 12,
                            color: selected
                                ? Colors.white
                                : FlutterFlowTheme.of(context).primaryText)),
                    selected: selected,
                    selectedColor: Color(0xFF16A085),
                    backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                  ),
                );
              },
            ),
          ),
          // Medicine grid
          Expanded(
            child: StreamBuilder<List<MedicineItem>>(
              stream: FirestoreService.streamMedicines(),
              builder: (ctx, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator(color: Color(0xFF16A085)));
                }
                if (snap.hasError) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.cloud_off, size: 48, color: Colors.grey),
                          SizedBox(height: 12),
                          Text('Could not load medicines',
                              style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
                          SizedBox(height: 6),
                          Text(
                              'Check your Firebase connection.\nError: ${snap.error}',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.inter(
                                  fontSize: 11, color: Colors.grey[600])),
                        ],
                      ),
                    ),
                  );
                }
                final all = snap.data ?? [];
                final filtered = _selectedCategory == 'All'
                    ? all
                    : all.where((m) => m.category == _selectedCategory).toList();

                if (filtered.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.medication_outlined, size: 48, color: Colors.grey),
                        SizedBox(height: 12),
                        Text('No medicines in this category',
                            style: GoogleFonts.inter(
                                color: Colors.grey[600])),
                      ],
                    ),
                  );
                }

                return GridView.builder(
                  padding: EdgeInsets.all(16),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.62,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (ctx, i) => _medicineCard(filtered[i]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _medicineCard(MedicineItem m) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: FlutterFlowTheme.of(context).alternate),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            child: AspectRatio(
              aspectRatio: 1.1,
              child: m.imageUrl.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: m.imageUrl,
                      fit: BoxFit.cover,
                      placeholder: (c, u) => Container(
                        color: Colors.grey[200],
                        child: Center(child: CircularProgressIndicator()),
                      ),
                      errorWidget: (c, u, e) => Container(
                        color: Colors.grey[200],
                        child: Icon(Icons.medication_outlined,
                            size: 40, color: Colors.grey),
                      ),
                    )
                  : Container(
                      color: Colors.grey[200],
                      child: Icon(Icons.medication_outlined,
                          size: 40, color: Colors.grey),
                    ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(m.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.inter(
                        fontSize: 13, fontWeight: FontWeight.w600)),
                SizedBox(height: 2),
                Text(m.manufacturer,
                    style: GoogleFonts.inter(
                        fontSize: 10,
                        color: FlutterFlowTheme.of(context).secondaryText)),
                SizedBox(height: 4),
                Text(m.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.inter(
                        fontSize: 11,
                        color: FlutterFlowTheme.of(context).secondaryText)),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('₹${m.price.toStringAsFixed(0)}',
                        style: GoogleFonts.inter(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF16A085))),
                    InkWell(
                      onTap: m.inStock ? () => _addToCart(m) : null,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: m.inStock
                              ? Color(0xFF16A085)
                              : Colors.grey,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(m.inStock ? 'Add' : 'Out',
                            style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showCart() {
    if (_cart.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Cart is empty')),
      );
      return;
    }
    showModalBottomSheet(
      context: context,
      backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => StreamBuilder<List<MedicineItem>>(
        stream: FirestoreService.streamMedicines(),
        builder: (c, snap) {
          final all = snap.data ?? [];
          final cartItems = all.where((m) => _cart.containsKey(m.id)).toList();
          double total = 0;
          for (var m in cartItems) {
            total += m.price * (_cart[m.id] ?? 0);
          }

          return Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Your Cart',
                    style: GoogleFonts.inter(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 12),
                ...cartItems.map((m) => Padding(
                      padding: EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text('${m.name} x${_cart[m.id]}',
                                style: GoogleFonts.inter(fontSize: 13)),
                          ),
                          Text(
                              '₹${(m.price * (_cart[m.id] ?? 0)).toStringAsFixed(0)}',
                              style: GoogleFonts.inter(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600)),
                        ],
                      ),
                    )),
                Divider(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total',
                        style: GoogleFonts.inter(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    Text('₹${total.toStringAsFixed(0)}',
                        style: GoogleFonts.inter(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF16A085))),
                  ],
                ),
                SizedBox(height: 16),
                FFButtonWidget(
                  onPressed: () async {
                    // Encode cart items as simple string (no dart:convert needed)
                    final itemsStr = cartItems.map((m) {
                      final qty = _cart[m.id] ?? 1;
                      final name = Uri.encodeComponent(m.name);
                      return '$name|$qty|${m.price}';
                    }).join(';');
                    Navigator.pop(ctx);
                    setState(() => _cart.clear());
                    context.pushNamed(
                      'CheckoutAddress',
                      queryParameters: {
                        'cartItems': itemsStr,
                        'total': total.toStringAsFixed(2),
                      },
                    );
                  },
                  text: 'Proceed to Checkout',
                  icon: Icon(Icons.arrow_forward_rounded,
                      size: 18, color: Colors.white),
                  options: FFButtonOptions(
                    width: double.infinity,
                    height: 48,
                    color: Color(0xFF16A085),
                    textStyle: GoogleFonts.inter(
                        color: Colors.white, fontWeight: FontWeight.w600),
                    borderRadius: BorderRadius.circular(10),
                    elevation: 0,
                  ),
                ),
                SizedBox(height: 8),
              ],
            ),
          );
        },
      ),
    );
  }
}
