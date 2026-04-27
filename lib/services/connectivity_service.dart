import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

/// Service to monitor internet connectivity
class ConnectivityService {
  static final Connectivity _connectivity = Connectivity();

  /// Check if currently connected to any network
  static Future<bool> isConnected() async {
    final results = await _connectivity.checkConnectivity();
    return results.any((r) =>
        r == ConnectivityResult.mobile ||
        r == ConnectivityResult.wifi ||
        r == ConnectivityResult.ethernet);
  }

  /// Stream of connectivity changes
  static Stream<bool> connectivityStream() {
    return _connectivity.onConnectivityChanged.map((results) {
      return results.any((r) =>
          r == ConnectivityResult.mobile ||
          r == ConnectivityResult.wifi ||
          r == ConnectivityResult.ethernet);
    });
  }
}

/// Widget that wraps a child and shows a "no internet" screen when offline.
/// Used at the app root or on the home screen.
class ConnectivityWrapper extends StatefulWidget {
  final Widget child;
  const ConnectivityWrapper({super.key, required this.child});

  @override
  State<ConnectivityWrapper> createState() => _ConnectivityWrapperState();
}

class _ConnectivityWrapperState extends State<ConnectivityWrapper> {
  bool? _isConnected;
  StreamSubscription<bool>? _sub;

  @override
  void initState() {
    super.initState();
    _check();
    _sub = ConnectivityService.connectivityStream().listen((connected) {
      if (mounted) setState(() => _isConnected = connected);
    });
  }

  Future<void> _check() async {
    final c = await ConnectivityService.isConnected();
    if (mounted) setState(() => _isConnected = c);
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isConnected == null) {
      // Initial check loading
      return widget.child;
    }
    if (_isConnected == false) {
      return _NoInternetScreen(onRetry: _check);
    }
    return widget.child;
  }
}

class _NoInternetScreen extends StatelessWidget {
  final VoidCallback onRetry;
  const _NoInternetScreen({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFFFF5F5),
                  ),
                  alignment: Alignment.center,
                  child: Icon(Icons.wifi_off_rounded,
                      size: 64, color: Color(0xFFE74C3C)),
                ),
                SizedBox(height: 24),
                Text('No Internet Connection',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2C3E50))),
                SizedBox(height: 12),
                Text(
                    'Please connect to the internet to use Seva. Many features like AI Triage, Rx Reader, and SafePulse require an active connection.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF7F8C8D),
                        height: 1.5)),
                SizedBox(height: 28),
                ElevatedButton.icon(
                  onPressed: onRetry,
                  icon: Icon(Icons.refresh, size: 18),
                  label: Text('Try Again'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF2980B9),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                    textStyle: TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w600),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
