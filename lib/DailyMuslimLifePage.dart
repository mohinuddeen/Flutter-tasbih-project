import 'package:flutter/material.dart';

class DailyMuslimLifePage extends StatelessWidget {
  const DailyMuslimLifePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text(
          '🌙 Daily Muslim Life Routine',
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
            // Subtitle
            const Text(
              'For Iman, Discipline, Protection & Closeness to Allah',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // Daily Intention Section
            _buildSection(
              title: '🕊️ DAILY INTENTION (NIYYAH)',
              content: '(Once in the morning)\n\n"Ya Allah, I intend to live this day to please You, obey You, and follow the Sunnah of Your Messenger ﷺ."',
            ),

            const SizedBox(height: 30),

            // Morning Routine Section
            _buildSection(
              title: '🌅 MORNING ROUTINE (After Fajr) — 15–25 Minutes',
              children: [
                _buildDhikrItem(
                  number: '1️⃣',
                  title: 'Pray Fajr on Time',
                  dhikr: '📌 Best in congregation if possible',
                  reference: '📖 "The two rak\'ah of Fajr are better than the world and what it contains." (Muslim)',
                ),
                const SizedBox(height: 20),
                _buildDhikrItem(
                  number: '2️⃣',
                  title: 'Morning Adhkār (Essential)',
                  dhikr: 'Recite with focus:\n\n• Āyat al-Kursī × 1\n• Surah Al-Ikhlāṣ, Al-Falaq, An-Nās × 3 each\n• Bismillāhilladhī lā yaḍurru… × 3\n• A\'ūdhu bi-kalimātillāhit-tāmmāt… × 1',
                  reference: '📌 Protection for the entire day',
                ),
                const SizedBox(height: 20),
                _buildDhikrItem(
                  number: '3️⃣',
                  title: 'Istighfār',
                  dhikr: 'Astaghfirullāh × 100',
                  reference: '📌 Cleans the heart and removes barriers.',
                ),
                const SizedBox(height: 20),
                _buildDhikrItem(
                  number: '4️⃣',
                  title: 'Qur\'an Connection (Minimum)',
                  dhikr: '📖 Read at least 5–10 verses\n(or 1 page if possible)',
                  reference: '📌 Even small, consistent Qur\'an is beloved to Allah.',
                ),
                const SizedBox(height: 20),
                _buildDhikrItem(
                  number: '5️⃣',
                  title: 'Morning Dhikr',
                  dhikr: 'SubḥānAllāh × 33\nAlḥamdulillāh × 33\nAllāhu Akbar × 34',
                  reference: null,
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Daytime Routine Section
            _buildSection(
              title: '☀️ DAYTIME ROUTINE (Throughout the Day)',
              children: [
                _buildDhikrItem(
                  number: '6️⃣',
                  title: 'Guard the Five Daily Prayers',
                  dhikr: '📌 Pray each salah on time\n📌 Focus on khushū‘, not speed.',
                  reference: null,
                ),
                const SizedBox(height: 20),
                _buildDhikrItem(
                  number: '7️⃣',
                  title: 'Sunnah in Daily Actions',
                  dhikr: 'Make intention for reward in:\n• Work\n• Eating\n• Helping others\n• Family responsibilities',
                  reference: '📖 "Actions are judged by intentions."',
                ),
                const SizedBox(height: 20),
                _buildDhikrItem(
                  number: '8️⃣',
                  title: 'Control the Tongue',
                  dhikr: 'Daily checklist:\n\n❌ No backbiting\n❌ No lying\n❌ No foul speech\n✅ Speak good or remain silent',
                  reference: null,
                ),
                const SizedBox(height: 20),
                _buildDhikrItem(
                  number: '9️⃣',
                  title: 'Constant Dhikr (Light but Continuous)',
                  dhikr: 'Anytime:\n• SubḥānAllāh\n• Alḥamdulillāh\n• Lā ilāha illā Allāh\n• Allāhu Akbar',
                  reference: '📌 Keeps the heart alive.',
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Evening Routine Section
            _buildSection(
              title: '🌙 EVENING ROUTINE (After Maghrib) — 10–15 Minutes',
              children: [
                _buildDhikrItem(
                  number: '🔟',
                  title: 'Evening Adhkār (Essential)',
                  dhikr: '• Āyat al-Kursī × 1\n• Surah Al-Ikhlāṣ, Al-Falaq, An-Nās × 3 each',
                  reference: '📌 Protection through the night.',
                ),
                const SizedBox(height: 20),
                _buildDhikrItem(
                  number: '1️⃣1️⃣',
                  title: 'Gratitude Reflection',
                  dhikr: 'Ask yourself:\n• What blessing did Allah give me today?\n• Did I thank Him?\n\nSay: Alḥamdulillāh ʿalā kulli ḥāl\n(All praise is for Allah in every situation)',
                  reference: null,
                ),
                const SizedBox(height: 20),
                _buildDhikrItem(
                  number: '1️⃣2️⃣',
                  title: 'Short Duʿā',
                  dhikr: 'Make duʿā for:\n• Forgiveness\n• Parents\n• Ummah\n• Guidance\n• A good ending (ḥusn al-khātimah)',
                  reference: null,
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Before Sleep Routine Section
            _buildSection(
              title: '🌌 BEFORE SLEEP ROUTINE — 5 Minutes',
              children: [
                _buildDhikrItem(
                  number: '1️⃣3️⃣',
                  title: 'Sleep on Sunnah',
                  dhikr: '• Perform wuḍūʾ\n• Sleep on right side',
                  reference: null,
                ),
                const SizedBox(height: 20),
                _buildDhikrItem(
                  number: '1️⃣4️⃣',
                  title: 'Sunnah Dhikr Before Sleep',
                  dhikr: 'SubḥānAllāh × 33\nAlḥamdulillāh × 33\nAllāhu Akbar × 34',
                  reference: null,
                ),
                const SizedBox(height: 20),
                _buildDhikrItem(
                  number: '1️⃣5️⃣',
                  title: 'Duʿā Before Sleep',
                  dhikr: 'Bismika Allāhumma amūtu wa aḥyā',
                  reference: '📌 Place your life in Allah\'s care.',
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Weekly & Regular Habits Section
            _buildSection(
              title: '🌿 WEEKLY & REGULAR HABITS',
              content: '✅ Pray Jumuʿah early\n✅ Send Salawāt on Prophet ﷺ daily (100 times)\n✅ Give sadaqah, even small\n✅ Keep ties of kinship\n✅ Seek Islamic knowledge (10 minutes/day)',
            ),

            const SizedBox(height: 30),

            // Daily Self-Check Section
            _buildSection(
              title: '🧠 DAILY SELF-CHECK (VERY IMPORTANT)',
              content: 'Ask yourself before sleep:\n\n• Did I pray on time?\n• Did I hurt anyone?\n• Did I remember Allah today?\n\n📌 Repent before sleeping.',
            ),

            const SizedBox(height: 30),

            // Core Principles Section
            _buildSection(
              title: '📌 CORE PRINCIPLES (SAVE THIS)',
              content: 'Salah is the foundation\n\nQur\'an is the heart\'s food\n\nDhikr is protection\n\nGood character is worship\n\nConsistency > quantity',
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
            const SizedBox(height: 15),
            Text(
              content,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
                height: 1.5,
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

  Widget _buildDhikrItem({
    required String number,
    required String title,
    required String dhikr,
    required String? reference,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
              child: Center(
                child: Text(
                  number,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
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
                  const SizedBox(height: 10),
                  Text(
                    dhikr,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                  if (reference != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      reference,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                        height: 1.4,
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
}