import 'package:flutter/material.dart';

class WuduGuidePage extends StatelessWidget {
  const WuduGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text(
          '💧 Wudūʾ (Ablution) Guide',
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
              'Daily Islamic Reference – Purification for Prayer & Closeness to Allah',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // Purpose Section
            _buildSection(
              title: 'Purpose',
              content: 'Wudūʾ cleans the body and prepares the heart for prayer, recitation of Qur\'an, and closeness to Allah.',
            ),

            const SizedBox(height: 30),

            // Intention Section
            _buildSection(
              title: '🕊️ INTENTION (NIYYAH)',
              content: 'Before starting wudūʾ, make the intention in your heart:\n\n"I intend to perform wudūʾ to purify myself for Salah and to please Allah."\n\n(No need to say aloud; intention in the heart is sufficient.)',
            ),

            const SizedBox(height: 30),

            // Conditions/Rules Section
            _buildSection(
              title: '1️⃣ CONDITIONS / RULES BEFORE WUDŪʾ',
              content: '• Body and clothes must be free from major impurity (najasah).\n• Hands, face, and mouth must be clean.\n• Intention (niyyah) is required.',
            ),

            const SizedBox(height: 30),

            // Step-by-Step Wudu Section
            _buildSection(
              title: '2️⃣ STEP-BY-STEP WUDŪʾ',
              children: [
                _buildWuduStep(
                  number: 'Say "Bismillāh"',
                  description: 'In the name of Allah before starting',
                  additional: null,
                ),
                const SizedBox(height: 15),
                _buildWuduStep(
                  number: 'Wash Hands',
                  description: 'Up to wrists 3 times',
                  additional: 'Make sure water reaches between fingers and nails.',
                ),
                const SizedBox(height: 15),
                _buildWuduStep(
                  number: 'Rinse Mouth (Madmadhah)',
                  description: '3 times',
                  additional: 'Use right hand to take water, swirl in mouth, then spit out.',
                ),
                const SizedBox(height: 15),
                _buildWuduStep(
                  number: 'Rinse Nose (Istinshāq)',
                  description: '3 times',
                  additional: 'Sniff water gently into nose and blow it out using left hand.',
                ),
                const SizedBox(height: 15),
                _buildWuduStep(
                  number: 'Wash Face',
                  description: '3 times',
                  additional: 'From hairline to chin, ear to ear.',
                ),
                const SizedBox(height: 15),
                _buildWuduStep(
                  number: 'Wash Arms',
                  description: '3 times each',
                  additional: 'Right arm, then left, from fingertips to elbow.',
                ),
                const SizedBox(height: 15),
                _buildWuduStep(
                  number: 'Wipe Head (Masah)',
                  description: 'Once',
                  additional: 'Wet hands and wipe head from front to back and back to front (optional: ears).',
                ),
                const SizedBox(height: 15),
                _buildWuduStep(
                  number: 'Wipe Ears',
                  description: 'Once',
                  additional: 'Inside with index fingers, behind with thumbs.',
                ),
                const SizedBox(height: 15),
                _buildWuduStep(
                  number: 'Wash Feet',
                  description: '3 times each',
                  additional: 'Right foot, then left, up to ankles, including between toes.',
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Sunnah/Additional Advice Section
            _buildSection(
              title: '3️⃣ SUNNAH / ADDITIONAL ADVICE',
              content: '• Wash 3 times for each part (Sunnah), at least once for obligation.\n• Sequence is important: hands → mouth → nose → face → arms → head → feet.\n• Wudūʾ must be continuous (avoid long gaps).\n• Avoid wasting water – use moderate amount.',
            ),

            const SizedBox(height: 30),

            // What to Recite Section
            _buildSection(
              title: '4️⃣ WHAT TO RECITE DURING OR AFTER WUDŪʾ',
              children: [
                const Text(
                  'During wudūʾ:',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 10),
                _buildRecitationItem(
                  text: 'You may say "Bismillāh" at start.',
                ),
                _buildRecitationItem(
                  text: 'Optionally, recite Shahādah:\n"Ashhadu an lā ilāha illallāh wa ashhadu anna Muḥammadan Rasūlullāh"',
                ),
                const SizedBox(height: 20),
                const Text(
                  'After completing wudūʾ (must do, Sunnah & recommended):',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 10),
                _buildRecitationItem(
                  text: 'Recite Tasbih / Dhikr once:\n\nأَشْهَدُ أَنْ لَا إِلَٰهَ إِلَّا اللهُ وَحْدَهُ لَا شَرِيكَ لَهُ، وَأَشْهَدُ أَنَّ مُحَمَّدًا عَبْدُهُ وَرَسُولُهُ\n\n(Ashhadu an lā ilāha illallāh waḥdahu lā sharīka lah, wa ashhadu anna Muḥammadan ʿabduhu wa rasūluh)',
                ),
                _buildRecitationItem(
                  text: 'Then say:\n\n"Allāhummajʿalnī min alladhīna yastaghfirūnaka wa yuṭahhirūn"\n(O Allah, make me among those who seek Your forgiveness and purify themselves)',
                ),
                const SizedBox(height: 15),
                _buildRecitationItem(
                  text: 'Special Dhikr After Wudūʾ (Highly Recommended):\n\n• SubḥānAllāh × 3\n• Alḥamdulillāh × 3\n• Allāhu Akbar × 3',
                ),
                const SizedBox(height: 15),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.green.withOpacity(0.3)),
                  ),
                  child: Text(
                    '📖 Hadith (Muslim): Whoever performs wudūʾ perfectly, then says: "Ashhadu an lā ilāha illallāh…" his sins are forgiven, even those under nails.',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // When to Do Wudu Section
            _buildSection(
              title: '5️⃣ WHEN TO DO WUDŪʾ',
              content: '• Before each Salah (Fajr, Zuhr, Asr, Maghrib, Isha)\n• Before touching or reciting the Qur\'an\n• Before Tahajjud or voluntary prayers\n• After breaking major impurity (urination, defecation, deep sleep, etc.)',
            ),

            const SizedBox(height: 30),

            // Breaks/Nullifiers Section
            _buildSection(
              title: '6️⃣ BREAKS / NULLIFIERS OF WUDŪʾ',
              content: '• Anything that exits from private parts (urine, stool, gas)\n• Deep sleep that makes you lose consciousness\n• Touching private parts without barrier\n• Bleeding heavily or vomiting (depending on madhhab)\n• Loss of sanity / intoxication',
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

  Widget _buildWuduStep({
    required String number,
    required String description,
    required String? additional,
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
                color: Colors.blue.withOpacity(0.2),
                border: Border.all(color: Colors.blue.withOpacity(0.5)),
              ),
              child: Center(
                child: Text(
                  '•',
                  style: TextStyle(
                    color: Colors.blueAccent,
                    fontSize: 18,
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
                    number,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),
                  if (additional != null) ...[
                    const SizedBox(height: 5),
                    Text(
                      additional,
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

  Widget _buildRecitationItem({required String text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.03),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 15,
            height: 1.5,
          ),
        ),
      ),
    );
  }
}