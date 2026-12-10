import 'package:flutter/material.dart';
import 'questions.dart';
import 'player_entry_screen.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final regular = allCategories.where((c) => !c.isBonus).toList();
    final bonus   = allCategories.where((c) => c.isBonus).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF232F3E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A242F),
        title: const Text('Choose Your Challenge'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Select a room to escape:',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 14,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 16),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.9,
                children:
                    regular.map((cat) => _CategoryCard(category: cat)).toList(),
              ),
              if (bonus.isNotEmpty) ...[
                const SizedBox(height: 24),
                const Text(
                  'BONUS ROOM',
                  style: TextStyle(
                    color: Colors.white38,
                    fontSize: 12,
                    letterSpacing: 3,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                for (final cat in bonus) _BonusBanner(category: cat),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

Color _accentFor(String id) {
  switch (id) {
    case 'aws':        return const Color(0xFFFF9900);
    case 'security':   return const Color(0xFF00C2FF);
    case 'linux':      return const Color(0xFF8BC34A);
    case 'networking': return const Color(0xFFAB47BC);
    case 'xmas':       return const Color(0xFFE53935);
    default:           return const Color(0xFFFF9900);
  }
}

void _openRoom(BuildContext context, Category category) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => PlayerEntryScreen(category: category)),
  );
}

// ── Regular room card ─────────────────────────────────────────────────────────

class _CategoryCard extends StatelessWidget {
  final Category category;
  const _CategoryCard({required this.category});

  @override
  Widget build(BuildContext context) {
    final accent = _accentFor(category.id);
    return GestureDetector(
      onTap: () => _openRoom(context, category),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1A242F),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: accent.withValues(alpha: 0.5), width: 2),
          boxShadow: [
            BoxShadow(
              color: accent.withValues(alpha: 0.12),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(category.emoji, style: const TextStyle(fontSize: 48)),
            const SizedBox(height: 10),
            Text(
              category.title,
              style: TextStyle(
                color: accent,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                category.roomName,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white54, fontSize: 11),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${category.questions.length} Questions',
                style: TextStyle(
                  color: accent,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Bonus (seasonal) banner ───────────────────────────────────────────────────

class _BonusBanner extends StatelessWidget {
  final Category category;
  const _BonusBanner({required this.category});

  @override
  Widget build(BuildContext context) {
    final accent = _accentFor(category.id);
    return GestureDetector(
      onTap: () => _openRoom(context, category),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF5A1414), Color(0xFF0F3D26)],
          ),
          border: Border.all(color: accent.withValues(alpha: 0.7), width: 2),
          boxShadow: [
            BoxShadow(
              color: accent.withValues(alpha: 0.25),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            const Text('🎄', style: TextStyle(fontSize: 52)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      '❄️ HOLIDAY SPECIAL',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    category.roomName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Help Santa keep the sleigh in the cloud. '
                    '${category.questions.length} questions in the pool.',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right, color: Colors.white70),
          ],
        ),
      ),
    );
  }
}
