import 'package:flutter/material.dart';
import 'FajrRoutinePage.dart';
import 'ZuhurRoutinePage.dart';
import 'AsarRoutinePage.dart';
import 'MaghribRoutinePage.dart';
import 'IshaRoutinePage.dart';
import 'DuaForJobPage.dart';
import 'DailyMuslimLifePage.dart';
import 'DailyForgivenessPage.dart';
import 'WuduGuidePage.dart';
import 'DailySalahGuidePage.dart';

class PrayerListPage extends StatelessWidget {
  const PrayerListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> prayers = [
      'Daily',
      'Interview',
      'Dua for Job',
      'Fajar',
      'Zuhur',
      'Asar',
      'Magrib',
      'Isha',
      'Forgiveness',
      'Wudu Guide',
      'Salah Guide'
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text(
          'Prayer Counters',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: prayers.length,
          itemBuilder: (context, index) {
            return PrayerListItem(
              title: prayers[index],
              index: index + 1,
              onTap: () {
                if (prayers[index] == 'Dua for Job') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DuaForJobPage(),
                    ),
                  );
                } else if (prayers[index] == 'Interview') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const InterviewDuasPage(),
                    ),
                  );
                } else if (prayers[index] == 'Fajar') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const FajrRoutinePage(),
                    ),
                  );
                } else if (prayers[index] == 'Zuhur') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ZuhurRoutinePage(),
                    ),
                  );
                } else if (prayers[index] == 'Asar') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AsarRoutinePage(),
                    ),
                  );
                } else if (prayers[index] == 'Magrib') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MaghribRoutinePage(),
                    ),
                  );
                } else if (prayers[index] == 'Isha') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const IshaRoutinePage(),
                    ),
                  );
                } else if (prayers[index] == 'Daily') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DailyMuslimLifePage(),
                    ),
                  );
                } else if (prayers[index] == 'Forgiveness') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DailyForgivenessPage(),
                    ),
                  );
                } else if (prayers[index] == 'Wudu Guide') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const WuduGuidePage(),
                    ),
                  );
                } else if (prayers[index] == 'Salah Guide') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DailySalahGuidePage(),
                    ),
                  );
                }
                // Add more conditions for other items if needed
              },
            );
          },
        ),
      ),
    );
  }
}

class PrayerListItem extends StatelessWidget {
  final String title;
  final int index;
  final VoidCallback? onTap;

  const PrayerListItem({
    super.key,
    required this.title,
    required this.index,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white12),
        ),
        child: Row(
          children: [
            // Number circle
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
              child: Center(
                child: Text(
                  '$index',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Title
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            // Arrow icon
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white30,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

class InterviewDuasPage extends StatelessWidget {
  const InterviewDuasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text(
          'Interview Day Duʿā',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Main Intention Section
              _buildSection(
                title: '🤲 Main Intention',
                content: 'Grant me halal rizq and what is best for me.',
              ),

              const SizedBox(height: 30),

              // Before Fajr Section
              _buildSection(
                title: '🌅 Before Fajr',
                children: [
                  _buildDuaItem(
                    number: '1',
                    title: 'Sūrah Al-Fath',
                    dua: 'Ya Allah, open what is best for me.',
                    arabic: null,
                    reference: null,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Before Leaving Home Section
              _buildSection(
                title: '🏠 Before Leaving Home',
                children: [
                  _buildDuaItem(
                    number: '2',
                    title: 'Rabbi ishraḥ lī ṣadrī',
                    dua: '"My Lord, expand for me my chest [with assurance]"\n(Surah Taha 20:25)',
                    arabic: 'رَبِّ اشْرَحْ لِي صَدْرِي',
                    reference: null,
                  ),
                  const SizedBox(height: 20),
                  _buildDuaItem(
                    number: '3',
                    title: 'Rabbi yassir lī amrī',
                    dua: '"...and ease for me my task"\n(Surah Taha 20:26)',
                    arabic: 'رَبِّ يَسِّرْ لِي أَمْرِي',
                    reference: null,
                  ),
                  const SizedBox(height: 20),
                  _buildDuaItem(
                    number: '4',
                    title: 'Allāhumma lā sahla',
                    dua: '"O Allah, there is no ease except in what You have made easy"',
                    arabic: 'اللَّهُمَّ لَا سَهْلَ إِلَّا مَا جَعَلْتَهُ سَهْلًا',
                    reference: null,
                  ),
                  const SizedBox(height: 20),
                  _buildDuaItem(
                    number: '5',
                    title: 'Hasbiyallāhu',
                    dua: '"Sufficient for me is Allah; there is no deity except Him."\n(Surah At-Tawbah 9:129)',
                    arabic: 'حَسْبِيَ اللَّهُ لَا إِلَهَ إِلَّا هُوَ',
                    reference: '× 7 times',
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Before Entering Interview Section
              _buildSection(
                title: '🚪 Before Entering Interview',
                children: [
                  _buildDuaItem(
                    number: '6',
                    title: 'Tawakkaltu ʿalallāh',
                    dua: '"I have placed my trust in Allah"',
                    arabic: 'تَوَكَّلْتُ عَلَى اللَّهِ',
                    reference: null,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // After Interview Section
              _buildSection(
                title: '✅ After Interview',
                children: [
                  _buildDuaItem(
                    number: '7',
                    title: 'Allāhumma khir lī',
                    dua: '"O Allah, choose for me [what is good]"',
                    arabic: 'اللَّهُمَّ اخْتَرْ لِي',
                    reference: null,
                  ),
                  const SizedBox(height: 20),
                  _buildDuaItem(
                    number: '8',
                    title: 'Allāhumma wakhtar lī',
                    dua: '"O Allah, select for me [what is best]"',
                    arabic: 'اللَّهُمَّ وَاخْتَرْ لِي',
                    reference: null,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Tips Section
              _buildSection(
                title: '💡 Reminders',
                children: [
                  const SizedBox(height: 10),
                  _buildTipItem(
                    icon: '📿',
                    text: 'Perform ablution (wudu) before starting the duas',
                  ),
                  _buildTipItem(
                    icon: '🕋',
                    text: 'Face the Qibla when making these supplications',
                  ),
                  _buildTipItem(
                    icon: '🙏',
                    text: 'Make dua with sincerity, humility, and certainty',
                  ),
                  _buildTipItem(
                    icon: '✨',
                    text: 'Send blessings upon Prophet Muhammad ﷺ before and after dua',
                  ),
                  _buildTipItem(
                    icon: '🤲',
                    text: 'Raise your hands while making dua',
                  ),
                  _buildTipItem(
                    icon: '💼',
                    text: 'Prepare professionally while trusting in Allah\'s plan',
                  ),
                ],
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection({
    String? title,
    String? content,
    List<Widget>? children,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          if (content != null) ...[
            const SizedBox(height: 10),
            Text(
              content,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
          if (children != null) ...[
            const SizedBox(height: 10),
            ...children,
          ],
        ],
      ),
    );
  }

  Widget _buildDuaItem({
    required String number,
    required String title,
    required String dua,
    required String? arabic,
    required String? reference,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
              child: Center(
                child: Text(
                  number,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (arabic != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      arabic,
                      style: const TextStyle(
                        color: Color(0xFFB5A7A7),
                        fontSize: 18,
                        fontFamily: 'Scheherazade',
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  Text(
                    dua,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),
                  if (reference != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      reference,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTipItem({required String icon, required String text}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            icon,
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}