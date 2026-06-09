import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class CustomConnectivityBanner extends StatelessWidget {
  const CustomConnectivityBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ConnectivityResult>>(
      stream: Connectivity().onConnectivityChanged,
      builder: (context, snapshot) {
        // Assume connected by default while loading
        bool isConnected = true;

        if (snapshot.hasData) {
          final results = snapshot.data!;
          // If the list of connections contains ONLY ConnectivityResult.none, we are offline.
          isConnected = !results.contains(ConnectivityResult.none) || results.length > 1;
        }

        return AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: isConnected
              ? const SizedBox.shrink()
              : Material(
                  elevation: 0,
                  color: Theme.of(context).colorScheme.errorContainer,
                  child: SafeArea(
                    bottom: false,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.wifi_off_rounded, 
                               color: Theme.of(context).colorScheme.onErrorContainer),
                          const SizedBox(width: 12),
                          Text(
                            "No Internet Connection",
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).colorScheme.onErrorContainer,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
        );
      },
    );
  }
}
