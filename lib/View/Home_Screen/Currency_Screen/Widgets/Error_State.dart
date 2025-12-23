import 'package:flutter/material.dart';

class ErrorState extends StatelessWidget {
  final String error;
  final VoidCallback onRetry;
  const ErrorState({super.key, required this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final isWeb = MediaQuery.of(context).size.width > 600;

    // Check if it's a network error
    final bool isNetworkError = error.toLowerCase().contains('socketexception') || 
                                error.toLowerCase().contains('host lookup') ||
                                error.toLowerCase().contains('connection failed');

    final String displayTitle = isNetworkError ? "No Internet Connection" : "Something went wrong";
    final String displayMessage = isNetworkError 
        ? "Please connect to the internet to fetch the latest prices." 
        : error;
    final IconData displayIcon = isNetworkError ? Icons.wifi_off_rounded : Icons.error_outline;

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: isWeb ? 400 : double.infinity),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(displayIcon, size: 64, color: isNetworkError ? Colors.orange : Colors.red),
              const SizedBox(height: 16),
              Text(
                displayTitle,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Poppins',
                ),
              ),
              const SizedBox(height: 8),
              Text(
                displayMessage,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontFamily: 'Poppins',
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00B14F),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: const Text(
                  "Try Again",
                  style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
