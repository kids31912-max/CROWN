import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

const kCrown = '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';
const kLogo = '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';
const gold = Color(0xFFFFD27A);
const cardC = Color(0xFF17123A);
const emojis = ['📖', '🔮', '🧪', '🌙', '⚗️', '🐉', '🪄', '🗝️', '🦉', '🧬'];

void main() => runApp(const LectureApp());

class LectureApp extends StatelessWidget {
  const LectureApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'CROWN',
        theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            colorSchemeSeed: const Color(0xFF8B5CF6)),
        builder: (c, child) =>
            Directionality(textDirection: TextDirection.rtl, child: child!),
        home: const HomePage(),
      );
}

Future<Directory> root() async {
  final d = Directory(
      p.join((await getApplicationDocumentsDirectory()).path, 'lectures'));
  if (!await d.exists()) await d.create(recursive: true);
  return d;
}

String clean(String s) => s.replaceAll(RegExp(r'[\\/:*?"<>|]'), '').trim();
String fmt(int n) => n > 1048576
    ? '${(n / 1048576).toStringAsFixed(1)} MB'
    : '${max(1, (n / 1024).round())} KB';
String emojiOf(String s) =>
    emojis[s.codeUnits.fold<int>(0, (a, b) => a + b) % emojis.length];

Future<String?> askName(BuildContext c, String title, [String init = '']) {
  final t = TextEditingController(text: init);
  return showDialog<String>(
    context: c,
    builder: (d) => AlertDialog(
      backgroundColor: cardC,
      title: Text(title, style: const TextStyle(color: gold)),
      content: TextField(controller: t, autofocus: true),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(d),
            child: const Text('پاشگەزبوونەوە')),
        FilledButton(
            onPressed: () => Navigator.pop(d, clean(t.text)),
            child: const Text('باشە')),
      ],
    ),
  );
}

Future<bool> confirm(BuildContext c, String msg) async =>
    await showDialog<bool>(
      context: c,
      builder: (d) => AlertDialog(
        backgroundColor: cardC,
        title: Text(msg),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(d, false),
              child: const Text('نەخێر')),
          FilledButton(
              onPressed: () => Navigator.pop(d, true),
              child: const Text('سڕینەوە')),
        ],
      ),
    ) ??
    false;

void snack(BuildContext c, String m) =>
    ScaffoldMessenger.of(c).showSnackBar(SnackBar(content: Text(m)));

class Sky extends StatelessWidget {
  final Widget child;
  const Sky({super.key, required this.child});
  @override
  Widget build(BuildContext context) => Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Color(0xFF3B1A7A), Color(0xFF0B0820), Color(0xFF5B1A55)],
          ),
        ),
        child: CustomPaint(
          painter: StarPainter(),
          child: Stack(children: [
            child,
            Positioned(
              top: MediaQuery.of(context).padding.top + 10,
              left: 12,
              child: IgnorePointer(
                  child: Image.memory(base64Decode(kLogo), width: 86, height: 86)),
            ),
          ]),
        ),
      );
}

class StarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final r = Random(7);
    for (var i = 0; i < 70; i++) {
      final paint = Paint()
        ..color = Colors.white.withOpacity(0.25 + r.nextDouble() * 0.6);
      canvas.drawCircle(
          Offset(r.nextDouble() * size.width, r.nextDouble() * size.height),
          0.6 + r.nextDouble() * 1.2,
          paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

Widget titleText(String t) => Text(
      t,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.w800,
        color: gold,
        shadows: [
          Shadow(color: Color(0x99FFD27A), blurRadius: 18),
          Shadow(color: Color(0x998B5CF6), blurRadius: 36),
        ],
      ),
    );

Widget emptyBox(String icon, String text) => Padding(
      padding: const EdgeInsets.only(top: 60),
      child: Column(children: [
        Text(icon, style: const TextStyle(fontSize: 54)),
        const SizedBox(height: 12),
        Text(text,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Color(0xFFA9A1D4), height: 1.9)),
      ]),
    );

class Tile extends StatelessWidget {
  final String icon, title, sub;
  final VoidCallback onTap;
  final Widget trailing;
  const Tile(
      {super.key,
      required this.icon,
      required this.title,
      required this.sub,
      required this.onTap,
      required this.trailing});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              color: cardC,
              gradient: const LinearGradient(
                  colors: [Color(0x408B5CF6), Color(0x20EC4899)]),
              border: Border.all(color: Colors.white24),
              boxShadow: const [
                BoxShadow(color: Color(0x388B5CF6), blurRadius: 22)
              ],
            ),
            child: Row(children: [
              Container(
                width: 54,
                height: 54,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color(0x33FFD27A),
                  border: Border.all(color: const Color(0x59FFD27A)),
                ),
                child: Text(icon, style: const TextStyle(fontSize: 28)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 17, fontWeight: FontWeight.w700)),
                      Text(sub,
                          style: const TextStyle(
                              color: Color(0xFFA9A1D4), fontSize: 13)),
                    ]),
              ),
              trailing,
            ]),
          ),
        ),
      );
}

PopupMenuButton<String> menu(void Function(String) on) =>
    PopupMenuButton<String>(
      onSelected: on,
      itemBuilder: (_) => const [
        PopupMenuItem(value: 'r', child: Text('ناوگۆڕین')),
        PopupMenuItem(value: 'd', child: Text('سڕینەوە')),
      ],
    );

// ---------------- Home: folders ----------------
class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Directory> dirs = [];
  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final r = await root();
    final l = r.listSync().whereType<Directory>().toList()
      ..sort((a, b) => a.path.compareTo(b.path));
    if (mounted) setState(() => dirs = l);
  }

  Future<void> create() async {
    final n = await askName(context, 'ناوی فۆڵدەر');
    if (n == null || n.isEmpty) return;
    final r = await root();
    final d = Directory(p.join(r.path, n));
    if (await d.exists()) {
      if (mounted) snack(context, 'ئەم ناوە پێشتر هەیە');
      return;
    }
    await d.create();
    load();
  }

  Future<void> act(Directory d, String v) async {
    if (v == 'r') {
      final n = await askName(context, 'ناوی نوێ', p.basename(d.path));
      if (n == null || n.isEmpty) return;
      final t = p.join(d.parent.path, n);
      if (await Directory(t).exists()) {
        if (mounted) snack(context, 'ئەم ناوە پێشتر هەیە');
        return;
      }
      await d.rename(t);
    } else if (await confirm(
        context, 'ئەم فۆڵدەرە و هەموو لێکەکانی بسڕدرێنەوە؟')) {
      await d.delete(recursive: true);
    }
    load();
  }

  @override
  Widget build(BuildContext context) => Sky(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 120),
              children: [
                Center(child: Image.memory(base64Decode(kCrown), width: 100)),
                const SizedBox(height: 6),
                titleText('oh shit here we go again'),
                const SizedBox(height: 6),
                const Center(
                    child: Text('CROWN',
                        style: TextStyle(
                            color: Color(0xFFA9A1D4), letterSpacing: 4))),
                const SizedBox(height: 22),
                if (dirs.isEmpty)
                  emptyBox('🔮',
                      'هێشتا هیچ فۆڵدەرێک نییە.\nدوگمەی خوارەوە دابگرە و یەکەمیان دروست بکە، وەک organic.')
                else
                  ...dirs.map((d) {
                    final n = p.basename(d.path);
                    final c = d.listSync().whereType<File>().length;
                    return Tile(
                      icon: emojiOf(n),
                      title: n,
                      sub: '$c لێک',
                      onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => FolderPage(dir: d)))
                          .then((_) => load()),
                      trailing: menu((v) => act(d, v)),
                    );
                  }),
              ],
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
          floatingActionButton: FloatingActionButton.extended(
            backgroundColor: gold,
            foregroundColor: const Color(0xFF1A1033),
            onPressed: create,
            icon: const Icon(Icons.add),
            label: const Text('فۆڵدەری نوێ',
                style: TextStyle(fontWeight: FontWeight.w800)),
          ),
        ),
      );
}

// ---------------- Folder: lectures ----------------
class FolderPage extends StatefulWidget {
  final Directory dir;
  const FolderPage({super.key, required this.dir});
  @override
  State<FolderPage> createState() => _FolderPageState();
}

class _FolderPageState extends State<FolderPage> {
  List<File> files = [];
  @override
  void initState() {
    super.initState();
    load();
  }

  void load() {
    final l = widget.dir.listSync().whereType<File>().toList()
      ..sort((a, b) => a.path.compareTo(b.path));
    setState(() => files = l);
  }

  String iconOf(String path) {
    switch (p.extension(path).toLowerCase()) {
      case '.pdf':
        return '📕';
      case '.doc':
      case '.docx':
        return '📘';
      case '.ppt':
      case '.pptx':
        return '📙';
      case '.xls':
      case '.xlsx':
        return '📗';
      case '.jpg':
      case '.jpeg':
      case '.png':
        return '🖼️';
      case '.mp4':
      case '.mkv':
        return '🎬';
      case '.mp3':
      case '.m4a':
        return '🎧';
      default:
        return '📄';
    }
  }

  Future<void> add() async {
    final res = await FilePicker.platform.pickFiles(allowMultiple: true);
    if (res == null) return;
    for (final f in res.files) {
      if (f.path == null) continue;
      final name = p.basename(f.path!);
      var target = p.join(widget.dir.path, name);
      var i = 1;
      while (await File(target).exists()) {
        target = p.join(widget.dir.path,
            '${p.basenameWithoutExtension(name)} ($i)${p.extension(name)}');
        i++;
      }
      await File(f.path!).copy(target);
    }
    load();
  }

  Future<void> openIt(File f) async {
    final r = await OpenFilex.open(f.path);
    if (r.type != ResultType.done && mounted) {
      snack(context, 'نەتوانرا بکرێتەوە: ${r.message}');
    }
  }

  Future<void> act(File f, String v) async {
    if (v == 'r') {
      final ext = p.extension(f.path);
      final n = await askName(
          context, 'ناوی نوێ', p.basenameWithoutExtension(f.path));
      if (n == null || n.isEmpty) return;
      final t = p.join(f.parent.path, '$n$ext');
      if (await File(t).exists()) {
        if (mounted) snack(context, 'ئەم ناوە پێشتر هەیە');
        return;
      }
      await f.rename(t);
    } else if (await confirm(context, 'ئەم لێکە بسڕدرێتەوە؟')) {
      await f.delete();
    }
    load();
  }

  @override
  Widget build(BuildContext context) => Sky(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('گەڕانەوە')),
                ),
                titleText(
                    '${emojiOf(p.basename(widget.dir.path))} ${p.basename(widget.dir.path)}'),
                const SizedBox(height: 6),
                Center(
                    child: Text('${files.length} لێک',
                        style: const TextStyle(color: Color(0xFFA9A1D4)))),
                const SizedBox(height: 22),
                if (files.isEmpty)
                  emptyBox('📚',
                      'ئەم فۆڵدەرە بەتاڵە.\nدوگمەی خوارەوە دابگرە و لێکەکانت لە file manager هەڵبژێرە.')
                else
                  ...files.map((f) => Tile(
                        icon: iconOf(f.path),
                        title: p.basename(f.path),
                        sub: fmt(f.lengthSync()),
                        onTap: () => openIt(f),
                        trailing: menu((v) => act(f, v)),
                      )),
              ],
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
          floatingActionButton: FloatingActionButton.extended(
            backgroundColor: gold,
            foregroundColor: const Color(0xFF1A1033),
            onPressed: add,
            icon: const Icon(Icons.add),
            label: const Text('زیادکردنی لێک',
                style: TextStyle(fontWeight: FontWeight.w800)),
          ),
        ),
      );
}
