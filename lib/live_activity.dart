import 'package:flutter/material.dart';
import 'dart:async';

enum LiveType { ojek, food, timer, music, charging }

class LiveActivity {
  final String id;
  final LiveType type;
  final String title;
  final String subtitle;
  final String detail;
  final double progress;
  final Color color;
  final IconData icon;
  LiveActivity({required this.id, required this.type, required this.title, required this.subtitle, required this.detail, required this.progress, required this.color, required this.icon});
  LiveActivity copyWith({String? subtitle, String? detail, double? progress}) {
    return LiveActivity(id: id, type: type, title: title, subtitle: subtitle ?? this.subtitle, detail: detail ?? this.detail, progress: progress ?? this.progress, color: color, icon: icon);
  }
}

class LiveActivityService extends ChangeNotifier {
  LiveActivity? current;
  void startOjek() {
    current = LiveActivity(id: "ojek1", type: LiveType.ojek, title: "Gojek - Beat Deluxe", subtitle: "Driver menuju ke kamu", detail: "Rull - B 1234 XYZ - 2 menit lagi", progress: 0.3, color: Colors.green, icon: Icons.motorcycle);
    notifyListeners(); _simulate();
  }
  void startFood() {
    current = LiveActivity(id: "food1", type: LiveType.food, title: "GoFood - Bakso 2 Lapis", subtitle: "Pesanan sedang disiapkan", detail: "Bakso 2 Lapis - Estimasi 25 menit", progress: 0.15, color: Colors.orange, icon: Icons.fastfood);
    notifyListeners(); _simulate();
  }
  void startTimer(int seconds) {
    current = LiveActivity(id: "timer1", type: LiveType.timer, title: "Timer", subtitle: "Sisa ${_format(seconds)}", detail: "Timer berjalan", progress: 1.0, color: Colors.orange, icon: Icons.timer);
    notifyListeners();
    Timer.periodic(Duration(seconds: 1), (t) {
      int left = seconds - t.tick;
      if (left <= 0) { t.cancel(); stop(); return; }
      current = current!.copyWith(subtitle: "Sisa ${_format(left)}", progress: left / seconds);
      notifyListeners();
    });
  }
  void startMusic() {
    current = LiveActivity(id: "music1", type: LiveType.music, title: "Beat Deluxe - Yanzxc02", subtitle: "Now Playing - Spotify", detail: "0:45 / 3:12", progress: 0.23, color: Colors.green, icon: Icons.music_note);
    notifyListeners();
  }
  void startCharging() {
    current = LiveActivity(id: "charge1", type: LiveType.charging, title: "Mengisi Daya", subtitle: "78% - Selesai dalam 25 menit", detail: "Fast Charging", progress: 0.78, color: Colors.green, icon: Icons.battery_charging_full);
    notifyListeners();
    Future.delayed(Duration(seconds: 4), () => stop());
  }
  void _simulate() {
    Timer.periodic(Duration(seconds: 3), (t) {
      if (current == null) { t.cancel(); return; }
      if (current!.progress >= 0.95) { t.cancel(); return; }
      double p = current!.progress + 0.1;
      current = current!.copyWith(progress: p, subtitle: p > 0.7 ? "Driver sudah dekat!" : "Driver menuju ke kamu");
      notifyListeners();
    });
  }
  void stop() { current = null; notifyListeners(); }
  String _format(int s) => "${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}";
}
