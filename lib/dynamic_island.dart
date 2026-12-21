import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'live_activity.dart';

class DynamicIslandV3 extends StatefulWidget {
  final LiveActivity? live;
  final Map<String, String>? notif;
  final VoidCallback onTapLive;
  final VoidCallback onTapNotif;
  DynamicIslandV3({this.live, this.notif, required this.onTapLive, required this.onTapNotif});
  @override
  _DynamicIslandV3State createState() => _DynamicIslandV3State();
}

class _DynamicIslandV3State extends State<DynamicIslandV3> with SingleTickerProviderStateMixin {
  bool expanded = false;
  late AnimationController ctrl;
  late Animation<double> wAnim, hAnim;
  @override
  void initState() {
    super.initState();
    ctrl = AnimationController(vsync: this, duration: Duration(milliseconds: 420));
    wAnim = Tween<double>(begin: 126, end: 350).animate(CurvedAnimation(parent: ctrl, curve: Curves.easeOutBack));
    hAnim = Tween<double>(begin: 36, end: 92).animate(CurvedAnimation(parent: ctrl, curve: Curves.easeOutBack));
  }
  @override
  void didUpdateWidget(DynamicIslandV3 old) {
    super.didUpdateWidget(old);
    if (widget.live != old.live || widget.notif != old.notif) {
      if (!expanded) { setState(() => expanded = true); ctrl.forward(); }
      Future.delayed(Duration(seconds: 3), () { if (mounted && expanded) { ctrl.reverse(); setState(() => expanded = false); } });
    }
  }
  void _tap() {
    if (widget.live != null) { widget.onTapLive(); return; }
    if (widget.notif != null) { widget.onTapNotif(); return; }
    setState(() => expanded = !expanded);
    expanded ? ctrl.forward() : ctrl.reverse();
  }
  @override
  Widget build(BuildContext context) {
    var live = widget.live;
    return GestureDetector(
      onTap: _tap,
      onLongPress: () { setState(() => expanded = !expanded); expanded ? ctrl.forward() : ctrl.reverse(); },
      child: AnimatedBuilder(animation: ctrl, builder: (c, _) {
        return Container(
          width: expanded ? wAnim.value : (live != null ? 210 : 126),
          height: expanded ? hAnim.value : 36,
          decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(expanded ? 26 : 20), boxShadow: [BoxShadow(color: Colors.black45, blurRadius: 14)]),
          child: expanded ? _expanded(live) : _collapsed(live),
        );
      }),
    );
  }
  Widget _collapsed(LiveActivity? live) {
    if (live == null) return Row(mainAxisAlignment: MainAxisAlignment.center, children: [Container(width: 10, height: 10, decoration: BoxDecoration(color: Colors.grey[800], shape: BoxShape.circle)), SizedBox(width: 10), Icon(Icons.face, color: Colors.white, size: 16)]);
    return Padding(padding: EdgeInsets.symmetric(horizontal: 12), child: Row(children: [Icon(live.icon, color: live.color, size: 18), SizedBox(width: 8), Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(4), child: LinearProgressIndicator(value: live.progress, backgroundColor: Colors.white24, valueColor: AlwaysStoppedAnimation(live.color), minHeight: 4))), SizedBox(width: 8), Text("${(live.progress*100).toInt()}%", style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold))]));
  }
  Widget _expanded(LiveActivity? live) {
    if (live != null) return Padding(padding: EdgeInsets.all(12), child: Row(children: [Container(width: 44, height: 44, decoration: BoxDecoration(color: live.color, borderRadius: BorderRadius.circular(12)), child: Icon(live.icon, color: Colors.white, size: 26)), SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [Text(live.title, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis), Text(live.subtitle, style: TextStyle(color: Colors.white70, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis), SizedBox(height: 4), ClipRRect(borderRadius: BorderRadius.circular(4), child: LinearProgressIndicator(value: live.progress, backgroundColor: Colors.white24, valueColor: AlwaysStoppedAnimation(live.color), minHeight: 4))])), Icon(Icons.keyboard_arrow_up, color: Colors.white54)]));
    if (widget.notif != null) return Padding(padding: EdgeInsets.all(12), child: Row(children: [Icon(Icons.notifications, color: Colors.white), SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [Text(widget.notif!["title"] ?? "", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)), Text(widget.notif!["msg"] ?? "", style: TextStyle(color: Colors.white70, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis)]))]));
    return Center(child: Text("Tap untuk buka", style: TextStyle(color: Colors.white, fontSize: 12)));
  }
}

class LiveDetailSheet extends StatelessWidget {
  final LiveActivity live;
  final VoidCallback onStop;
  LiveDetailSheet({required this.live, required this.onStop});
  @override
  Widget build(BuildContext context) {
    return Container(padding: EdgeInsets.all(22), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(28))), child: Column(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
      SizedBox(height: 16),
      Row(children: [Container(width: 60, height: 60, decoration: BoxDecoration(color: live.color, borderRadius: BorderRadius.circular(16)), child: Icon(live.icon, color: Colors.white, size: 32)), SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(live.title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Text(live.subtitle, style: TextStyle(color: Colors.grey))]))]),
      SizedBox(height: 16),
      Container(padding: EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(16)), child: Column(children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Progress"), Text("${(live.progress*100).toInt()}%", style: TextStyle(fontWeight: FontWeight.bold))]), SizedBox(height: 8), LinearProgressIndicator(value: live.progress, minHeight: 8, borderRadius: BorderRadius.circular(8)), SizedBox(height: 10), Text(live.detail)])),
      SizedBox(height: 16),
      Row(children: [Expanded(child: ElevatedButton(onPressed: () => Navigator.pop(context), child: Text("Lihat Detail"))), SizedBox(width: 10), Expanded(child: OutlinedButton(onPressed: () { Navigator.pop(context); onStop(); }, child: Text("Tutup")))]),
    ]));
  }
}

class ReplyNotifSheet extends StatefulWidget {
  final Map<String, String> notif;
  ReplyNotifSheet({required this.notif});
  @override
  _ReplyNotifSheetState createState() => _ReplyNotifSheetState();
}
class _ReplyNotifSheetState extends State<ReplyNotifSheet> {
  final TextEditingController _ctrl = TextEditingController();
  final MethodChannel _channel = MethodChannel('ios_launcher/notif');
  bool isSending = false;
  void _send() async {
    if (_ctrl.text.isEmpty) return;
    setState(() => isSending = true);
    await _channel.invokeMethod("replyNotif", {"text": _ctrl.text, "key": widget.notif["key"]});
    setState(() => isSending = false);
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Balasan terkirim ke ${widget.notif["app"]}"), backgroundColor: Colors.green));
  }
  @override
  Widget build(BuildContext context) {
    return Container(padding: EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(26))), child: Column(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
      SizedBox(height: 14),
      Row(children: [CircleAvatar(child: Icon(Icons.chat), backgroundColor: Colors.green[100]), SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(widget.notif["title"] ?? "", style: TextStyle(fontWeight: FontWeight.bold)), Text(widget.notif["msg"] ?? "", style: TextStyle(color: Colors.grey), maxLines: 2, overflow: TextOverflow.ellipsis)]))]),
      SizedBox(height: 16),
      TextField(controller: _ctrl, autofocus: true, decoration: InputDecoration(hintText: "Balas ${widget.notif["app"]}...", border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)), suffixIcon: IconButton(icon: isSending ? SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : Icon(Icons.send, color: Colors.blue), onPressed: _send))),
      SizedBox(height: 8),
      Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: ["Oke", "Siap kak", "OTW"].map((t) => ActionChip(label: Text(t), onPressed: () { _ctrl.text = t; _send(); })).toList()),
    ]));
  }
}
