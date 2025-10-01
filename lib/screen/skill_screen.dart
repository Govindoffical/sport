import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/skill.dart';
import '../widgets/skill_category_row.dart';

class SkillsScreen extends StatefulWidget {
  const SkillsScreen({super.key});

  @override
  State<SkillsScreen> createState() => _SkillsScreenState();
}

class _SkillsScreenState extends State<SkillsScreen> {
  // --- STATE VARIABLES ---
  Map<String, List<Skill>> _groupedSkills = {};
  final PageController _bannerController = PageController();
  int _currentBannerIndex = 0;

  // --- UI THEME & STYLING ---
  final Color _primaryColor = const Color(0xFF1F2A47);
  final Color _accentColor = const Color(0xFF00C2FF);
  final Color _backgroundColor = const Color(0xFF0F172A);
  final Color _cardColor = const Color(0xFF1E293B);
  final Color _textColor = Colors.white;
  final Color _secondaryTextColor = Colors.grey[300]!;

  // --- STATIC DATA ---
  final List<String> _levelOrder = ["Basic", "Intermediate", "Advanced"];
  final List<Map<String, String>> _motivationalBanners = [
    {
      'image': 'https://images.unsplash.com/photo-1546519638-68e109498ffc?w=800&h=400&fit=crop',
      'title': 'Master the Fundamentals',
      'subtitle': 'Great players are built on strong basics'
    },
    {
      'image': 'https://images.unsplash.com/photo-1504450758481-7338eba7524a?w=800&h=400&fit=crop',
      'title': 'Practice Makes Perfect',
      'subtitle': 'Every shot counts towards your success'
    },
    {
      'image': 'https://images.unsplash.com/photo-1519861531473-9200262188bf?w=800&h=400&fit=crop',
      'title': 'Elevate Your Game',
      'subtitle': 'Push beyond your limits every day'
    },
  ];

  // --- LIFECYCLE METHODS ---

  @override
  void initState() {
    super.initState();
    _loadAndGroupSkills();
    _startBannerAnimation();
  }

  @override
  void dispose() {
    _bannerController.dispose();
    super.dispose();
  }

  // --- LOGIC METHODS ---

  void _startBannerAnimation() {
    Future.delayed(const Duration(seconds: 5), () {
      if (_bannerController.hasClients) {
        int nextPage = _currentBannerIndex + 1;
        if (nextPage >= _motivationalBanners.length) {
          nextPage = 0;
        }
        _bannerController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
        _startBannerAnimation();
      }
    });
  }

  void _loadAndGroupSkills() {
    const String jsonString = '''
    [
      {"name": "Dribbling", "level": "Basic", "image": "https://cdn.britannica.com/21/233921-050-69BE4DB8/Stephen-Curry-Golden-State-Warriors-Dillon-Brooks-Memphis-Grizzlies-NBA-action-2022.jpg"},
      {"name": "Chest Pass", "level": "Basic", "image": "https://assets.website-files.com/5ddabea1cd7d37be3420fcd0/5e28f51874cbda647715c6ce_image-asset.png"},
      {"name": "Free Throws", "level": "Basic", "image": "https://media.nbcsportsbayarea.com/2023/05/Steph-Curry-Getty-free-throw.jpg?quality=85&strip=all&resize=1200%2C675"},
      {"name": "Defensive Stance", "level": "Basic", "image": "https://cdn-attachments.timesofmalta.com/741451e6d33e85e201c934e341520f7cd83e2ca8-1599662427-5f58e95b-1920x1280.jpg"},
      {"name": "Layup Technique", "level": "Intermediate", "image": "Intermediate", "image": "https://images.unsplash.com/photo-1519861531473-9200262188bf?w=400&h=300&fit=crop&q=80"},
      {"name": "Jump Shot", "level": "Intermediate", "image": "https://blog.skilldevelopmentcoach.com/hubfs/michael-jordan-jump-shots.jpg"},
      {"name": "Screen Setting", "level": "Intermediate", "image": "https://i.ytimg.com/vi/06qcA9PSsb0/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLBi2jbLHjpf_AUtDMq26-t1U5jjBw"},
      {"name": "Rebounding", "level": "Intermediate", "image": "https://basketballhq.com/wp-content/uploads/2015/12/Basketball-Rebounding-Drills.jpg"},
      {"name": "Three-Point Shot", "level": "Advanced", "image": "https://static01.nyt.com/images/2013/04/26/sports/y-jp-threepointer/y-jp-threepointer-superJumbo.jpg"},
      {"name": "Crossover Dribble", "level": "Advanced", "image": "https://i.ytimg.com/vi/7jzWqJeiW-A/maxresdefault.jpg"},
      {"name": "Pick & Roll", "level": "Advanced", "image": "https://preview.redd.it/who-are-the-best-pick-and-roll-players-in-the-nba-right-now-v0-7tmufla2wu5e1.jpg?width=601&format=pjpg&auto=webp&s=f2383e6dd82054362142da713a3ed4458046a7ec"}
    ]
    ''';

    final List<dynamic> parsedList = json.decode(jsonString);
    final List<Skill> allSkills = parsedList.map((item) => Skill.fromJson(item)).toList();

    final Map<String, List<Skill>> grouped = {};
    for (var skill in allSkills) {
      if (!grouped.containsKey(skill.level)) {
        grouped[skill.level] = [];
      }
      grouped[skill.level]!.add(skill);
    }

    setState(() {
      _groupedSkills = grouped;
    });
  }

  // --- UI HELPER METHODS ---

  LinearGradient _getLevelGradient(String level) {
    switch (level) {
      case "Basic":
        return const LinearGradient(
          colors: [Color(0xFF00796B), Color(0xFF4DB6AC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case "Intermediate":
        return const LinearGradient(
          colors: [Color(0xFF1976D2), Color(0xFF64B5F6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case "Advanced":
        return const LinearGradient(
          colors: [Color(0xFF5E35B1), Color(0xFF9575CD)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      default:
        return LinearGradient(
          colors: [_accentColor, const Color(0xFF0077B6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
    }
  }

  Color _getLevelBoxShadowColor(String level) {
    switch (level) {
      case "Basic":
        return const Color(0xFF00796B);
      case "Intermediate":
        return const Color(0xFF1976D2);
      case "Advanced":
        return const Color(0xFF5E35B1);
      default:
        return _accentColor;
    }
  }

  IconData _getLevelIcon(String level) {
    switch (level) {
      case "Basic":
        return Icons.foundation;
      case "Intermediate":
        return Icons.trending_up;
      case "Advanced":
        return Icons.star;
      default:
        return Icons.sports_basketball;
    }
  }

  // --- BUILD METHOD ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Basketball Skills',
            style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: 24, color: _textColor)),
        backgroundColor: _primaryColor,
        elevation: 0,
        centerTitle: true,
      ),
      backgroundColor: _backgroundColor,
      body: _groupedSkills.isEmpty
          ? Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(_accentColor),
        ),
      )
          : ListView(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        children: [
          _buildBannerSection(),
          const SizedBox(height: 24),
          _buildHeaderSection(),
          const SizedBox(height: 24),
          _buildSkillsSection(),
        ],
      ),
    );
  }

  // --- UI SUB-BUILDERS ---

  Widget _buildBannerSection() {
    return Container(
      height: 200,
      margin: const EdgeInsets.only(bottom: 24),
      child: Stack(
        children: [
          PageView.builder(
            controller: _bannerController,
            itemCount: _motivationalBanners.length,
            onPageChanged: (index) {
              setState(() {
                _currentBannerIndex = index;
              });
            },
            itemBuilder: (context, index) {
              final banner = _motivationalBanners[index];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: NetworkImage(banner['image']!),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [Colors.black.withOpacity(0.8), Colors.transparent],
                    ),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(banner['title']!, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(banner['subtitle']!, style: TextStyle(color: Colors.grey[300], fontSize: 14)),
                    ],
                  ),
                ),
              );
            },
          ),
          Positioned(
            bottom: 10,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _motivationalBanners.length,
                    (index) => Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentBannerIndex == index
                        ? _accentColor
                        : Colors.white.withOpacity(0.5),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Master Basketball Skills', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: _textColor)),
          const SizedBox(height: 8),
          Text('Progress from beginner to pro with structured training', style: TextStyle(fontSize: 16, color: _secondaryTextColor)),
        ],
      ),
    );
  }

  Widget _buildSkillsSection() {
    return Column(
      children: [
        for (String level in _levelOrder)
          if (_groupedSkills.containsKey(level))
            Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: Column(
                children: [
                  _buildCategoryHeader(level),
                  const SizedBox(height: 16),
                  SkillCategoryRow(
                    skills: _groupedSkills[level]!,
                    cardColor: _cardColor,
                    textColor: _textColor,
                  ),
                ],
              ),
            )
      ],
    );
  }

  Widget _buildCategoryHeader(String level) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: _getLevelGradient(level),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: _getLevelBoxShadowColor(level).withOpacity(0.4),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(_getLevelIcon(level), color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                '$level Level',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${_groupedSkills[level]!.length} skills',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

