import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:device_apps/device_apps.dart';
import 'package:local_auth/local_auth.dart';
import 'dart:ui';
import 'live_activity.dart';
import 'dynamic_island.dart';

void main() => runApp(IOS18Launcher());

class IconPack { final String name; final Color bg; final Color fg; final double radius; IconPack(this.name, this.bg, this.fg, this.radius); }
List<IconPack> iconPacks = [
  IconPack("iOS Default", Colors.white, Colors.black, 16),
  IconPack("iOS Dark", Colors.black, Colors.white, 16),
  IconPack("Neon", Color(0xFF1A1A2E), Color(0xFF00F5D4), 18),
  IconPack("Pastel", Color(0xFFFFC8DD), Color(0xFF6A0572), 22),
  IconPack("Glass", Color(0x88FFFFFF), Colors.white, 18),
];

class IOS18Launcher extends StatefulWidget { @override _IOS18LauncherState createState() => _IOS18LauncherState(); }
class _IOS18LauncherState extends State<IOS18Launcher> {
  bool isLocked = true;
  int currentPack = 0;
  String wallpaper = "https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=1080&q=80";
  List<String> wallpapers = ["https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=1080&q=80","https://images.unsplash.com/photo-1614851099511-773084f6911d?w=1080&q=80","https
