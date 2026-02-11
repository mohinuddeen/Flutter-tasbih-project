import 'package:flutter/material.dart';

class DailySalahGuidePage extends StatelessWidget {
  const DailySalahGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text(
          '🕌 Daily Namāz (Salah) Guide',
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
              'Muslim Reference – Second Pillar of Islam',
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
              content: 'Performing Salah purifies the soul, strengthens connection with Allah, and is the second pillar of Islam.',
            ),

            const SizedBox(height: 30),

            // Conditions Before Salah Section
            _buildSection(
              title: '🕊️ CONDITIONS BEFORE SALAH',
              content: '• Cleanliness / Tahārah\n  Body, clothes, and place must be clean.\n  Perform Wudūʾ before each prayer.\n\n• Clothing & Covering (\'Awrah)\n  Men: cover from navel to knees (at minimum).\n  Women: cover entire body except face and hands.\n\n• Facing Qiblah\n  Face Kaaba in Makkah (direction of prayer).\n\n• Intention (Niyyah)\n  Have intention in the heart for specific prayer (Fajr, Zuhr, etc.).\n  No need to say aloud.',
            ),

            const SizedBox(height: 30),

            // Prayer Timings & Rak'ahs Section
            _buildSection(
              title: '🕰️ DAILY PRAYER TIMINGS & RAK\'AHS',
              children: [
                _buildPrayerTable(),
                const SizedBox(height: 15),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.green.withOpacity(0.3)),
                  ),
                  child: const Text(
                    '📌 Jumuʿah replaces Zuhr on Friday (for men, in congregation).',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Step-by-Step Salah Section
            _buildSection(
              title: '1️⃣ STEP-BY-STEP SALAH',
              children: [
                _buildSalahStep(
                  number: '1',
                  title: 'Takbīr (Start of Salah)',
                  action: 'Stand upright',
                  dhikr: 'Raise hands to ears and say:\nAllāhu Akbar (Allah is the Greatest)',
                ),
                const SizedBox(height: 20),
                _buildSalahStep(
                  number: '2',
                  title: 'Qiyām (Standing Recitation)',
                  action: 'Surah Al-Fātihah (Obligatory)',
                  dhikr: '"Alḥamdulillāh… Āmin"\n\nThen recite another Surah (e.g., Al-Ikhlāṣ)',
                ),
                const SizedBox(height: 20),
                _buildSalahStep(
                  number: '3',
                  title: 'Rukū‘ (Bowing)',
                  action: 'Bow at waist, hands on knees',
                  dhikr: 'Say:\nSubḥāna Rabbiyal-\'Aẓīm ×3\n(Glory is to my Lord, the Mighty)',
                ),
                const SizedBox(height: 20),
                _buildSalahStep(
                  number: '4',
                  title: 'Qawmah (Standing after Rukū‘)',
                  action: 'Stand straight after bowing',
                  dhikr: 'Say:\nSami‘Allāhu liman ḥamidah\n(Allah hears the one who praises Him)\n\nThen:\nRabbana wa lakal-ḥamd\n(Our Lord, to You belongs all praise)',
                ),
                const SizedBox(height: 20),
                _buildSalahStep(
                  number: '5',
                  title: 'Sujūd (Prostration)',
                  action: 'Prostrate on forehead, nose, palms, knees, toes',
                  dhikr: 'Say:\nSubḥāna Rabbiyal-A\'lā ×3\n(Glory is to my Lord, the Most High)\n\nSit briefly, then prostrate again\nSay same dhikr',
                ),
                const SizedBox(height: 20),
                _buildSalahStep(
                  number: '6',
                  title: 'Tashahhud (Sitting)',
                  action: 'After 2nd rak‘ah (or last rak‘ah) sit and recite:',
                  dhikr: 'At-tahiyyātu lillāhi waṣ-ṣalawātu waṭ-ṭayyibāt…\n(All greetings, prayers, and pure words are for Allah…)\n\nSend Salawāt on Prophet ﷺ:\nAllāhumma ṣalli \'alā Muḥammad…',
                ),
                const SizedBox(height: 20),
                _buildSalahStep(
                  number: '7',
                  title: 'Salam (Ending Salah)',
                  action: 'Turn head right and say:',
                  dhikr: 'As-salāmu \'alaykum wa raḥmatullāh\n\nTurn head left and repeat\n\n📌 Salah complete',
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Additional Sunnah Practices Section
            _buildSection(
              title: '2️⃣ ADDITIONAL SUNNAH PRACTICES',
              content: '• Duʿā before Salah:\n  "Allahumma aj\'alni min attawwābīn…" (Seek acceptance & purification)\n\n• Sunnah after Salah:\n  Recite SubḥānAllāh ×33, Alḥamdulillāh ×33, Allāhu Akbar ×34\n\n• Tahajjud / Night Prayer optional for extra reward',
            ),

            const SizedBox(height: 30),

            // Tips & Rules Section
            _buildSection(
              title: '4️⃣ TIPS & RULES',
              content: '• Always pray on time.\n• Maintain khushū‘ (focus and humility).\n• Repeat Astaghfār and Salawāt after Salah.\n• If missed, perform Qadā (make-up) prayer immediately.\n• For travel, follow shortened prayers (Qasr) if allowed.',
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

  Widget _buildPrayerTable() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          // Header Row
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.2),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'Prayer',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    'Obligatory Rak\'ahs',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  child: Text(
                    'Sunnah / Nafl',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
          ),

          // Prayer Rows
          _buildPrayerRow('Fajr', '2', '2 Sunnah before'),
          _buildPrayerRowDivider(),
          _buildPrayerRow('Zuhr', '4', '4 Sunnah before + 2 after'),
          _buildPrayerRowDivider(),
          _buildPrayerRow('Asr', '4', 'Optional 2 Sunnah before'),
          _buildPrayerRowDivider(),
          _buildPrayerRow('Maghrib', '3', '2 Sunnah after'),
          _buildPrayerRowDivider(),
          _buildPrayerRow('Isha', '4', '2 Sunnah after'),
        ],
      ),
    );
  }

  Widget _buildPrayerRow(String prayer, String obligatory, String sunnah) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.02),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              prayer,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              obligatory,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Text(
              sunnah,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrayerRowDivider() {
    return Container(
      height: 1,
      color: Colors.white.withOpacity(0.1),
    );
  }

  Widget _buildSalahStep({
    required String number,
    required String title,
    required String action,
    required String dhikr,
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
                color: Colors.green.withOpacity(0.2),
                border: Border.all(color: Colors.green.withOpacity(0.5)),
              ),
              child: Center(
                child: Text(
                  number,
                  style: const TextStyle(
                    color: Colors.greenAccent,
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
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.03),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Action:',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          action,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Dhikr / Recitation:',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          dhikr,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 15,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}