import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Firestore service for medicines, orders, activity
class FirestoreService {
  static final _db = FirebaseFirestore.instance;

  // ========== MEDICINES ==========

  /// Stream all medicines
  static Stream<List<MedicineItem>> streamMedicines() {
    return _db
        .collection('medicines')
        .orderBy('name')
        .snapshots()
        .map((snap) => snap.docs
            .map((d) => MedicineItem.fromDoc(d.id, d.data()))
            .toList());
  }

  /// Get medicines by category
  static Future<List<MedicineItem>> getMedicinesByCategory(String category) async {
    final snap = await _db
        .collection('medicines')
        .where('category', isEqualTo: category)
        .get();
    return snap.docs.map((d) => MedicineItem.fromDoc(d.id, d.data())).toList();
  }

  /// One-time seed: insert default medicine inventory (call only if empty)
  static Future<void> seedMedicinesIfEmpty() async {
    final snap = await _db.collection('medicines').limit(1).get();
    if (snap.docs.isNotEmpty) return;

    final batch = _db.batch();
    for (final med in _defaultMedicines) {
      final ref = _db.collection('medicines').doc();
      batch.set(ref, med);
    }
    await batch.commit();
  }

  // ========== ORDERS ==========

  static Future<String> createOrder({
    required List<Map<String, dynamic>> items,
    required double totalAmount,
    required String deliveryAddress,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception('User not logged in');

    final ref = await _db.collection('orders').add({
      'userId': user.uid,
      'items': items,
      'totalAmount': totalAmount,
      'deliveryAddress': deliveryAddress,
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
    });
    return ref.id;
  }

  static Stream<List<Map<String, dynamic>>> streamMyOrders() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return Stream.value([]);
    return _db
        .collection('orders')
        .where('userId', isEqualTo: user.uid)
        .snapshots()
        .map((snap) => snap.docs
            .map((d) => {'id': d.id, ...d.data()})
            .toList());
  }

  // ========== USER ACTIVITY (recent events) ==========

  static Future<void> logActivity({
    required String type,
    required String title,
    String? subtitle,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    await _db
        .collection('users')
        .doc(user.uid)
        .collection('activity')
        .add({
      'type': type,
      'title': title,
      'subtitle': subtitle ?? '',
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  static Stream<List<Map<String, dynamic>>> streamRecentActivity({int limit = 5}) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return Stream.value([]);
    return _db
        .collection('users')
        .doc(user.uid)
        .collection('activity')
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snap) => snap.docs
            .map((d) => {'id': d.id, ...d.data()})
            .toList());
  }
}

/// Medicine item model
class MedicineItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final bool inStock;
  final String manufacturer;

  MedicineItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.inStock,
    required this.manufacturer,
  });

  factory MedicineItem.fromDoc(String id, Map<String, dynamic> data) {
    return MedicineItem(
      id: id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      imageUrl: data['imageUrl'] ?? '',
      category: data['category'] ?? 'General',
      inStock: data['inStock'] ?? true,
      manufacturer: data['manufacturer'] ?? '',
    );
  }
}

// Default medicine inventory for first-time seeding
final List<Map<String, dynamic>> _defaultMedicines = [
  {
    'name': 'Paracetamol 500mg',
    'description': 'Fever and pain relief tablet',
    'price': 30.0,
    'imageUrl':
        'https://images.unsplash.com/photo-1587854692152-cbe660dbde88?w=400',
    'category': 'Pain Relief',
    'inStock': true,
    'manufacturer': 'Cipla',
  },
  {
    'name': 'Crocin Advance',
    'description': 'Fast-acting paracetamol for headache and fever',
    'price': 45.0,
    'imageUrl':
        'https://images.unsplash.com/photo-1550572017-edd951b55104?w=400',
    'category': 'Pain Relief',
    'inStock': true,
    'manufacturer': 'GSK',
  },
  {
    'name': 'Dolo 650',
    'description': 'Paracetamol 650mg for moderate fever',
    'price': 32.0,
    'imageUrl':
        'https://images.unsplash.com/photo-1626516050305-2a0dbf92d77f?w=400',
    'category': 'Pain Relief',
    'inStock': true,
    'manufacturer': 'Micro Labs',
  },
  {
    'name': 'Azithromycin 500mg',
    'description': 'Antibiotic for bacterial infections',
    'price': 120.0,
    'imageUrl':
        'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=400',
    'category': 'Antibiotics',
    'inStock': true,
    'manufacturer': 'Pfizer',
  },
  {
    'name': 'Amoxicillin 500mg',
    'description': 'Broad-spectrum antibiotic capsules',
    'price': 85.0,
    'imageUrl':
        'https://images.unsplash.com/photo-1471864190281-a93a3070b6de?w=400',
    'category': 'Antibiotics',
    'inStock': true,
    'manufacturer': 'Sun Pharma',
  },
  {
    'name': 'Cetirizine 10mg',
    'description': 'Antihistamine for allergies and cold',
    'price': 25.0,
    'imageUrl':
        'https://images.unsplash.com/photo-1558960214-f4283a743867?w=400',
    'category': 'Allergy',
    'inStock': true,
    'manufacturer': 'Dr Reddy',
  },
  {
    'name': 'Levocet-M',
    'description': 'Anti-allergy with Montelukast',
    'price': 95.0,
    'imageUrl':
        'https://images.unsplash.com/photo-1631549916768-4119b2e5f926?w=400',
    'category': 'Allergy',
    'inStock': true,
    'manufacturer': 'Lupin',
  },
  {
    'name': 'Omeprazole 20mg',
    'description': 'Acidity and gastric reflux relief',
    'price': 65.0,
    'imageUrl':
        'https://images.unsplash.com/photo-1585435557343-3b092031a831?w=400',
    'category': 'Gastric',
    'inStock': true,
    'manufacturer': 'Zydus',
  },
  {
    'name': 'Pan-D',
    'description': 'Pantoprazole for acid reflux and ulcers',
    'price': 110.0,
    'imageUrl':
        'https://images.unsplash.com/photo-1550572017-4a5ec73c5b40?w=400',
    'category': 'Gastric',
    'inStock': true,
    'manufacturer': 'Alkem',
  },
  {
    'name': 'ORS Powder',
    'description': 'Oral rehydration salts for dehydration',
    'price': 18.0,
    'imageUrl':
        'https://images.unsplash.com/photo-1550572017-9c4e7da3c6ec?w=400',
    'category': 'Essentials',
    'inStock': true,
    'manufacturer': 'FDC',
  },
  {
    'name': 'Vitamin D3 60K',
    'description': 'High-strength vitamin D supplement',
    'price': 145.0,
    'imageUrl':
        'https://images.unsplash.com/photo-1550572017-edd951b55104?w=400',
    'category': 'Vitamins',
    'inStock': true,
    'manufacturer': 'Mankind',
  },
  {
    'name': 'Becosules Capsules',
    'description': 'B-complex vitamins with Vitamin C',
    'price': 85.0,
    'imageUrl':
        'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=400',
    'category': 'Vitamins',
    'inStock': true,
    'manufacturer': 'Pfizer',
  },
  {
    'name': 'Shelcal 500',
    'description': 'Calcium supplement with Vitamin D3',
    'price': 110.0,
    'imageUrl':
        'https://images.unsplash.com/photo-1587854692152-cbe660dbde88?w=400',
    'category': 'Vitamins',
    'inStock': true,
    'manufacturer': 'Torrent',
  },
  {
    'name': 'Metformin 500mg',
    'description': 'Type 2 diabetes management',
    'price': 55.0,
    'imageUrl':
        'https://images.unsplash.com/photo-1626516050305-2a0dbf92d77f?w=400',
    'category': 'Diabetes',
    'inStock': true,
    'manufacturer': 'USV',
  },
  {
    'name': 'Telmisartan 40mg',
    'description': 'Blood pressure control tablet',
    'price': 95.0,
    'imageUrl':
        'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=400',
    'category': 'Cardiac',
    'inStock': true,
    'manufacturer': 'Glenmark',
  },
  {
    'name': 'Digene Gel',
    'description': 'Instant antacid for heartburn',
    'price': 115.0,
    'imageUrl':
        'https://images.unsplash.com/photo-1559757175-0eb30cd8c063?w=400',
    'category': 'Gastric',
    'inStock': true,
    'manufacturer': 'Abbott',
  },
  {
    'name': 'Combiflam',
    'description': 'Ibuprofen + Paracetamol for pain and inflammation',
    'price': 40.0,
    'imageUrl':
        'https://images.unsplash.com/photo-1550572017-edd951b55104?w=400',
    'category': 'Pain Relief',
    'inStock': true,
    'manufacturer': 'Sanofi',
  },
  {
    'name': 'Betadine Antiseptic',
    'description': 'Antiseptic solution for wounds and cuts',
    'price': 75.0,
    'imageUrl':
        'https://images.unsplash.com/photo-1563213126-a4273aed2016?w=400',
    'category': 'First Aid',
    'inStock': true,
    'manufacturer': 'Win-Medicare',
  },
];
