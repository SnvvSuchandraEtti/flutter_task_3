import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class _CourseModule {
  final String title;
  final IconData icon;
  final Color color;
  int completed;
  final int total;
  final String samplePhrase;
  final String meaning;

  _CourseModule({
    required this.title,
    required this.icon,
    required this.color,
    required this.completed,
    required this.samplePhrase,
    required this.meaning,
  }) : total = 5;
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final List<String> _skillLevels = ['Beginner', 'Intermediate', 'Advanced'];
  String _chosenLevel = 'Beginner';
  bool _darkMode = false;

  late final List<_CourseModule> _modules = [
    _CourseModule(
      title: 'Basics',
      icon: Icons.menu_book_rounded,
      color: const Color(0xFFD97706),
      completed: 4,
      samplePhrase: '¡Hola! ¿Cómo estás?',
      meaning: 'Hello! How are you?',
    ),
    _CourseModule(
      title: 'Occupations',
      icon: Icons.work_outline_rounded,
      color: const Color(0xFFDC2626),
      completed: 1,
      samplePhrase: 'Soy ingeniero de software.',
      meaning: 'I am a software engineer.',
    ),
    _CourseModule(
      title: 'Conversation',
      icon: Icons.chat_bubble_outline_rounded,
      color: const Color(0xFF2563EB),
      completed: 3,
      samplePhrase: 'Mucho gusto en conocerte.',
      meaning: 'Nice to meet you.',
    ),
    _CourseModule(
      title: 'Places',
      icon: Icons.location_on_outlined,
      color: const Color(0xFF059669),
      completed: 1,
      samplePhrase: '¿Dónde está la estación?',
      meaning: 'Where is the station?',
    ),
    _CourseModule(
      title: 'Family Members',
      icon: Icons.groups_outlined,
      color: const Color(0xFF7C3AED),
      completed: 2,
      samplePhrase: 'Mi familia vive cerca.',
      meaning: 'My family lives nearby.',
    ),
    _CourseModule(
      title: 'Foods',
      icon: Icons.restaurant_outlined,
      color: const Color(0xFF0284C7),
      completed: 1,
      samplePhrase: 'Me gustaría un café, por favor.',
      meaning: 'I would like a coffee, please.',
    ),
  ];

  int get _completedLessons => _modules.fold(0, (s, m) => s + m.completed);
  int get _totalLessons => _modules.fold(0, (s, m) => s + m.total);
  double get _progress => _totalLessons == 0 ? 0 : _completedLessons / _totalLessons;
  int get _milestones => _modules.where((m) => m.completed >= 3).length;

  void _openModuleQuiz(_CourseModule m) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('${m.title} — Practice Card'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: m.color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                m.samplePhrase,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: m.color),
              ),
            ),
            const SizedBox(height: 10),
            Text('Meaning: ${m.meaning}', style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 6),
            Text('Progress: ${m.completed}/${m.total} lessons completed', style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
        actions: [
          if (m.completed > 0)
            TextButton(
              onPressed: () {
                setState(() => m.completed -= 1);
                Navigator.pop(ctx);
              },
              child: const Text('Undo 1'),
            ),
          FilledButton(
            onPressed: () {
              if (m.completed < m.total) {
                setState(() => m.completed += 1);
              }
              Navigator.pop(ctx);
            },
            child: Text(m.completed < m.total ? 'Complete Lesson +1' : 'Completed!'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bg = _darkMode ? const Color(0xFF0E141B) : const Color(0xFFFDF8F2);
    final card = _darkMode ? const Color(0xFF17202B) : Colors.white;
    final ink = _darkMode ? const Color(0xFFF1F5F9) : const Color(0xFF1E293B);
    final muted = _darkMode ? const Color(0xFF94A3B8) : const Color(0xFF64748B);

    return Theme(
      data: (_darkMode ? ThemeData.dark(useMaterial3: true) : ThemeData.light(useMaterial3: true)).copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE07A18),
          brightness: _darkMode ? Brightness.dark : Brightness.light,
        ),
      ),
      child: Scaffold(
        backgroundColor: bg,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFE07A18), Color(0xFFF5A536)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(36)),
                ),
                child: SafeArea(
                  bottom: false,
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 760),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Row(
                                  children: [
                                    Icon(Icons.translate_rounded, color: Colors.white, size: 22),
                                    SizedBox(width: 8),
                                    Text('LinguaPath', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                                  ],
                                ),
                                const Text('Course', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                                Row(
                                  children: [
                                    IconButton(
                                      tooltip: _darkMode ? 'Light mode' : 'Dark mode',
                                      onPressed: () => setState(() => _darkMode = !_darkMode),
                                      icon: Icon(_darkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded, color: Colors.white),
                                    ),
                                    IconButton(
                                      tooltip: 'Reset demo progress',
                                      onPressed: () {
                                        setState(() {
                                          for (final m in _modules) {
                                            m.completed = 0;
                                          }
                                        });
                                      },
                                      icon: const Icon(Icons.refresh_rounded, color: Colors.white),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 18),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text('Spanish',
                                          style: TextStyle(fontSize: 34, color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
                                      const SizedBox(height: 10),
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(22),
                                        ),
                                        child: DropdownButtonHideUnderline(
                                          child: DropdownButton2<String>(
                                            isExpanded: true,
                                            items: _skillLevels
                                                .map((lvl) => DropdownMenuItem<String>(
                                                      value: lvl,
                                                      child: Text(lvl,
                                                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFFB45309))),
                                                    ))
                                                .toList(),
                                            value: _chosenLevel,
                                            onChanged: (v) {
                                              if (v != null) setState(() => _chosenLevel = v);
                                            },
                                            buttonStyleData: const ButtonStyleData(
                                              padding: EdgeInsets.symmetric(horizontal: 16),
                                              height: 40,
                                              width: 156,
                                            ),
                                            menuItemStyleData: const MenuItemStyleData(height: 40),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 18),
                                      Row(
                                        children: [
                                          const Icon(Icons.workspace_premium_rounded, color: Colors.white, size: 18),
                                          const SizedBox(width: 6),
                                          Text(
                                            '$_milestones ${_milestones == 1 ? "Milestone" : "Milestones"} · $_completedLessons/$_totalLessons lessons',
                                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                SizedBox(
                                  height: 108,
                                  width: 108,
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      CircularProgressIndicator(
                                        value: _progress,
                                        color: Colors.white,
                                        backgroundColor: Colors.white30,
                                        strokeCap: StrokeCap.round,
                                        strokeWidth: 7,
                                      ),
                                      Center(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              '${(_progress * 100).round()}%',
                                              style: const TextStyle(fontSize: 23, color: Colors.white, fontWeight: FontWeight.w900),
                                            ),
                                            const Text('completed', style: TextStyle(fontSize: 11, color: Colors.white)),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Course Modules', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: ink)),
                            Text('Tap a card to practice', style: TextStyle(fontSize: 12, color: muted)),
                          ],
                        ),
                        const SizedBox(height: 14),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final cols = constraints.maxWidth >= 560 ? 3 : 2;
                            return GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: _modules.length,
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: cols,
                                crossAxisSpacing: 14,
                                mainAxisSpacing: 14,
                                childAspectRatio: constraints.maxWidth < 380 ? 0.88 : 1.0,
                              ),
                              itemBuilder: (context, i) {
                                final m = _modules[i];
                                return Material(
                                  color: card,
                                  borderRadius: BorderRadius.circular(20),
                                  elevation: _darkMode ? 0 : 2,
                                  shadowColor: Colors.black12,
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(20),
                                    onTap: () => _openModuleQuiz(m),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: m.color.withValues(alpha: _darkMode ? 0.25 : 0.14)),
                                      ),
                                      padding: const EdgeInsets.all(14),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 52,
                                            width: 52,
                                            decoration: BoxDecoration(
                                              color: m.color.withValues(alpha: 0.12),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(m.icon, color: m.color, size: 26),
                                          ),
                                          const SizedBox(height: 10),
                                          Text(m.title,
                                              textAlign: TextAlign.center,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: ink)),
                                          const SizedBox(height: 2),
                                          Text('${m.completed}/${m.total}',
                                              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: muted)),
                                          const SizedBox(height: 10),
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(999),
                                            child: LinearProgressIndicator(
                                              minHeight: 7,
                                              value: m.completed / m.total,
                                              color: m.color,
                                              backgroundColor: m.color.withValues(alpha: 0.15),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
