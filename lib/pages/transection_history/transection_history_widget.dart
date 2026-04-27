import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/services/firestore_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'transection_history_model.dart';
export 'transection_history_model.dart';

class TransectionHistoryWidget extends StatefulWidget {
  const TransectionHistoryWidget({super.key});

  static String routeName = 'TransectionHistory';
  static String routePath = '/transectionHistory';

  @override
  State<TransectionHistoryWidget> createState() =>
      _TransectionHistoryWidgetState();
}

class _TransectionHistoryWidgetState extends State<TransectionHistoryWidget> {
  late TransectionHistoryModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  String _filter = 'all';

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TransectionHistoryModel());
  }

  @override
  void dispose() {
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
        title: Text('Transaction History',
            style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: FlutterFlowTheme.of(context).primaryText)),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Filter chips
          Container(
            height: 50,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _chip('All', 'all'),
                SizedBox(width: 8),
                _chip('Pending', 'pending'),
                SizedBox(width: 8),
                _chip('Completed', 'delivered'),
                SizedBox(width: 8),
                _chip('Cancelled', 'cancelled'),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<List<Map<String, dynamic>>>(
              stream: FirestoreService.streamMyOrders(),
              builder: (ctx, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return Center(
                      child: CircularProgressIndicator(color: Color(0xFF2980B9)));
                }
                final all = snap.data ?? [];
                final filtered = _filter == 'all'
                    ? all
                    : all.where((o) {
                        final status = o['status']?.toString() ?? 'pending';
                        if (_filter == 'pending') {
                          return status == 'pending' || status == 'processing';
                        }
                        return status == _filter;
                      }).toList();

                if (filtered.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.receipt_long_outlined,
                              size: 64, color: Colors.grey[400]),
                          SizedBox(height: 12),
                          Text('No transactions yet',
                              style: GoogleFonts.inter(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey[700])),
                          SizedBox(height: 6),
                          Text(
                              'Your order history will appear here once you purchase medicines',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.inter(
                                  fontSize: 12, color: Colors.grey[500])),
                        ],
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  padding: EdgeInsets.all(16),
                  itemCount: filtered.length,
                  itemBuilder: (ctx, i) => _transactionCard(filtered[i]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, String value) {
    final selected = _filter == value;
    return ChoiceChip(
      label: Text(label,
          style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: selected ? Colors.white : FlutterFlowTheme.of(context).primaryText)),
      selected: selected,
      selectedColor: Color(0xFF27AE60),
      backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
      onSelected: (_) => setState(() => _filter = value),
    );
  }

  Widget _transactionCard(Map<String, dynamic> order) {
    final total = order['totalAmount'] ?? 0;
    final status = order['status']?.toString() ?? 'pending';
    final ts = order['createdAt'];
    String dateStr = 'Recently';
    if (ts is Timestamp) {
      final dt = ts.toDate();
      final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
      dateStr = '${dt.day} ${months[dt.month - 1]} ${dt.year}';
    }
    final items = (order['items'] as List?) ?? [];
    final itemsDesc = items.isEmpty
        ? 'Medicine order'
        : items.length == 1
            ? items[0]['name']?.toString() ?? 'Medicine'
            : '${items.length} medicines';

    Color statusColor;
    String statusLabel;
    IconData statusIcon;
    switch (status) {
      case 'delivered':
        statusColor = Color(0xFF27AE60);
        statusLabel = 'Completed';
        statusIcon = Icons.check_circle;
        break;
      case 'cancelled':
        statusColor = Color(0xFFE74C3C);
        statusLabel = 'Cancelled';
        statusIcon = Icons.cancel;
        break;
      default:
        statusColor = Color(0xFFF39C12);
        statusLabel = 'Pending';
        statusIcon = Icons.access_time;
    }

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Color(0xFFE67E22).withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.medication_outlined,
                color: Color(0xFFE67E22), size: 22),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Medicine Purchase',
                    style: GoogleFonts.inter(
                        fontSize: 14, fontWeight: FontWeight.w600)),
                SizedBox(height: 2),
                Text(itemsDesc,
                    style: GoogleFonts.inter(
                        fontSize: 12, color: Colors.grey[600])),
                SizedBox(height: 4),
                Text(dateStr,
                    style: GoogleFonts.inter(
                        fontSize: 11, color: Colors.grey[500])),
                SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('₹${(total as num).toStringAsFixed(0)}',
                        style: GoogleFonts.inter(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: FlutterFlowTheme.of(context).primaryText)),
                    Row(
                      children: [
                        Icon(statusIcon, size: 13, color: statusColor),
                        SizedBox(width: 3),
                        Text(statusLabel,
                            style: GoogleFonts.inter(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: statusColor)),
                      ],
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
}
