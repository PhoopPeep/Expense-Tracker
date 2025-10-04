import 'package:flutter/material.dart';

/// ErrorWidget - Widget สำหรับแสดงข้อผิดพลาด
/// ใช้เมื่อเกิดข้อผิดพลาดในการโหลดข้อมูล
class ErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  final IconData? icon;
  final Color? color;

  const ErrorWidget({
    Key? key,
    required this.message,
    this.onRetry,
    this.icon,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ไอคอนข้อผิดพลาด
            Icon(
              icon ?? Icons.error_outline,
              size: 64,
              color: color ?? Colors.red,
            ),
            const SizedBox(height: 16),
            
            // ข้อความข้อผิดพลาด
            Text(
              'Error occurred',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color ?? Colors.red,
              ),
            ),
            const SizedBox(height: 8),
            
            Text(
              message,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            
            // ปุ่มลองใหม่
            if (onRetry != null)
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: color ?? Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// ErrorCard - Widget สำหรับแสดงข้อผิดพลาดในรูปแบบ Card
/// ใช้เมื่อต้องการแสดงข้อผิดพลาดในส่วนของเนื้อหา
class ErrorCard extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  final IconData? icon;
  final Color? color;

  const ErrorCard({
    Key? key,
    required this.message,
    this.onRetry,
    this.icon,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ไอคอนข้อผิดพลาด
            Icon(
              icon ?? Icons.error_outline,
              size: 48,
              color: color ?? Colors.red,
            ),
            const SizedBox(height: 12),
            
            // ข้อความข้อผิดพลาด
            Text(
              'Error occurred',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color ?? Colors.red,
              ),
            ),
            const SizedBox(height: 8),
            
            Text(
              message,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            
            // ปุ่มลองใหม่
            if (onRetry != null)
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: color ?? Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// NetworkErrorWidget - Widget สำหรับแสดงข้อผิดพลาดเครือข่าย
/// ใช้เมื่อเกิดข้อผิดพลาดในการเชื่อมต่อเครือข่าย
class NetworkErrorWidget extends StatelessWidget {
  final VoidCallback? onRetry;

  const NetworkErrorWidget({
    Key? key,
    this.onRetry,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ErrorWidget(
      message: 'Cannot connect to network\nPlease check your internet connection',
      onRetry: onRetry,
      icon: Icons.wifi_off,
      color: Colors.orange,
    );
  }
}

/// DataErrorWidget - Widget สำหรับแสดงข้อผิดพลาดข้อมูล
/// ใช้เมื่อเกิดข้อผิดพลาดในการโหลดข้อมูล
class DataErrorWidget extends StatelessWidget {
  final VoidCallback? onRetry;

  const DataErrorWidget({
    Key? key,
    this.onRetry,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ErrorWidget(
      message: 'Cannot load data\nPlease try again',
      onRetry: onRetry,
      icon: Icons.data_usage,
      color: Colors.blue,
    );
  }
}

/// ServerErrorWidget - Widget สำหรับแสดงข้อผิดพลาดเซิร์ฟเวอร์
/// ใช้เมื่อเกิดข้อผิดพลาดจากเซิร์ฟเวอร์
class ServerErrorWidget extends StatelessWidget {
  final VoidCallback? onRetry;

  const ServerErrorWidget({
    Key? key,
    this.onRetry,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ErrorWidget(
      message: 'Server error\nPlease try again',
      onRetry: onRetry,
      icon: Icons.cloud_off,
      color: Colors.red,
    );
  }
}
