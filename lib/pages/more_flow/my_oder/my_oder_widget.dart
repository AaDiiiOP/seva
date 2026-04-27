import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/services/firestore_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'my_oder_model.dart';
export 'my_oder_model.dart';

class MyOderWidget extends StatefulWidget {
  const MyOderWidget({super.key});

  static String routeName = 'MyOder';
  static String routePath = '/myOder';

  @override
  State<MyOderWidget> createState() => _MyOderWidgetState();
}

class _MyOderWidgetState extends State<MyOderWidget>
    with TickerProviderStateMixin {
  late MyOderModel _model;
  late TabController _tabController;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MyOderModel());
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _model.dispose();
    super.dispose();
  }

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
        title: Text('My Orders',
            style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: FlutterFlowTheme.of(context).primaryText)),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Color(0xFF2980B9),
          unselectedLabelColor: Colors.grey[600],
          indicatorColor: Color(0xFF2980B9),
          labelStyle: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 14),
          tabs: [
            Tab(text: 'Processing'),
            Tab(text: 'Delivered'),
            Tab(text: 'Cancelled'),
          ],
        ),
      ),
      body: StreamBuilder<List<Map<String, dynamic>>>(
        stream: FirestoreService.streamMyOrders(),
        builder: (ctx, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return Center(
                child: CircularProgressIndicator(color: Color(0xFF2980B9)));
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
                    Text('Could not load orders',
                        style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            );
          }
          final all = snap.data ?? [];
          final processing = all.where((o) => (o['status'] ?? 'pending') == 'pending' || o['status'] == 'processing').toList();
          final delivered = all.where((o) => o['status'] == 'delivered').toList();
          final cancelled = all.where((o) => o['status'] == 'cancelled').toList();

          return TabBarView(
            controller: _tabController,
            children: [
              _ordersList(processing, 'processing'),
              _ordersList(delivered, 'delivered'),
              _ordersList(cancelled, 'cancelled'),
            ],
          );
        },
      ),
    );
  }

  Widget _ordersList(List<Map<String, dynamic>> orders, String statusType) {
    if (orders.isEmpty) {
      String msg;
      IconData icon;
      if (statusType == 'delivered') {
        msg = 'No delivered orders yet';
        icon = Icons.local_shipping_outlined;
      } else if (statusType == 'cancelled') {
        msg = 'No cancelled orders';
        icon = Icons.cancel_outlined;
      } else {
        msg = 'No orders yet\nOrder medicines to see them here';
        icon = Icons.shopping_bag_outlined;
      }
      return Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 56, color: Colors.grey[400]),
              SizedBox(height: 12),
              Text(msg,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                      fontSize: 14, color: Colors.grey[600])),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: orders.length,
      itemBuilder: (ctx, i) => _orderCard(orders[i]),
    );
  }

  Widget _orderCard(Map<String, dynamic> order) {
    final items = (order['items'] as List?) ?? [];
    final total = order['totalAmount'] ?? 0;
    final status = order['status']?.toString() ?? 'pending';
    final ts = order['createdAt'];
    String dateStr = 'Recently';
    if (ts is Timestamp) {
      final dt = ts.toDate();
      dateStr = '${dt.day}/${dt.month}/${dt.year}';
    }

    Color statusColor;
    String statusLabel;
    switch (status) {
      case 'delivered':
        statusColor = Color(0xFF27AE60);
        statusLabel = 'Delivered';
        break;
      case 'cancelled':
        statusColor = Color(0xFFE74C3C);
        statusLabel = 'Cancelled';
        break;
      case 'processing':
        statusColor = Color(0xFFF39C12);
        statusLabel = 'Processing';
        break;
      default:
        statusColor = Color(0xFF8E44AD);
        statusLabel = 'Pending';
    }

    final orderId = order['id']?.toString() ?? '';
    final shortId = orderId.length > 8 ? orderId.substring(0, 8) : orderId;

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: FlutterFlowTheme.of(context).alternate),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Order #$shortId',
                  style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2980B9))),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(statusLabel,
                    style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: statusColor)),
              ),
            ],
          ),
          SizedBox(height: 10),
          ...items.map<Widget>((item) {
            final m = item as Map<String, dynamic>;
            return Padding(
              padding: EdgeInsets.only(bottom: 4),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                        '${m['name'] ?? ''} x${m['quantity'] ?? 1}',
                        style: GoogleFonts.inter(fontSize: 13)),
                  ),
                  Text(
                      '₹${((m['price'] ?? 0) * (m['quantity'] ?? 1)).toStringAsFixed(0)}',
                      style: GoogleFonts.inter(
                          fontSize: 13, fontWeight: FontWeight.w500)),
                ],
              ),
            );
          }).toList(),
          Divider(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(dateStr,
                  style: GoogleFonts.inter(
                      fontSize: 11, color: Colors.grey[600])),
              Text('Total: ₹${(total as num).toStringAsFixed(0)}',
                  style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF16A085))),
            ],
          ),
        ],
      ),
    );
  }
}
