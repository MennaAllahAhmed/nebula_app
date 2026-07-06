import 'package:flutter/material.dart';

// ignore: camel_case_types
class notFoundResult extends StatelessWidget {
  final bool isError;
  final VoidCallback? onRetry;

  const notFoundResult({super.key, this.isError = false, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isError ? 'Try again' :  'Not Found',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'font',
              color: Color(0xFF00FFCC),
              fontSize: 34,
              shadows: [
                Shadow(
                  color: Color(0xff00ffcc),
                  offset: Offset(0, 2),
                  blurRadius: 15,
                ),
              ],
            ),
          ),
          if (isError && onRetry != null) ...[
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffA611FE),
                foregroundColor: Colors.white,
              ),
              onPressed: onRetry,
              child: Text(
                'إعادة المحاولة',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
