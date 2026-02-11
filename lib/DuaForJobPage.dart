import 'package:flutter/material.dart';

class DuaForJobPage extends StatefulWidget {
  const DuaForJobPage({super.key});

  @override
  State<DuaForJobPage> createState() => _DuaForJobPageState();
}

class _DuaForJobPageState extends State<DuaForJobPage> {
  // Simple counter
  int currentCount = 0;

  void _incrementCounter() {
    setState(() {
      currentCount++;
    });
  }

  void _resetCounter() {
    setState(() {
      currentCount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text(
          '🌿 Daily Duʿā & Dhikr Routine',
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
                'For Halal Job, Wealth, Barakah & Marriage Ease',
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
                content: 'Say once, sincerely:\n\n"Ya Allah, I ask You for halal rizq, a good and stable job, barakah in my earnings, and independence from need."',
              ),

              const SizedBox(height: 30),

              // Morning Routine Section
              _buildSection(
                title: '🌅 MORNING ROUTINE (After Fajr) — 20–25 Minutes',
                children: [
                  _buildDhikrItem(
                    number: '1️⃣',
                    title: 'Two Rak\'ah Ṣalāt al-Ḥājah',
                    dhikr: 'Intention: "O Allah, I seek from You halal income, job stability, ease for my marriage, and relief from financial stress."\n\n➡️ After salah, raise your hands and speak to Allah in your own words.',
                    reference: null,
                  ),
                  const SizedBox(height: 20),
                  _buildDhikrItem(
                    number: '2️⃣',
                    title: 'Istighfār (Forgiveness)',
                    dhikr: 'Astaghfirullāh × 100',
                    reference: '📖 "Seek forgiveness from your Lord… He will provide for you wealth and children."\n(Qur\'an 71:10–12)',
                  ),
                  const SizedBox(height: 20),
                  _buildDhikrItem(
                    number: '3️⃣',
                    title: 'Rizq & Opening Dhikr',
                    dhikr: 'Yā Fattāḥ, Yā Razzāq × 111',
                    reference: null,
                  ),
                  const SizedBox(height: 20),
                  _buildDhikrItem(
                    number: '4️⃣',
                    title: 'Qur\'anic Duʿā for Sustenance',
                    dhikr: 'Rabbi innī limā anzalta ilayya min khayrin faqīr\n(رَبِّ إِنِّي لِمَا أَنزَلْتَ إِلَيَّ مِنْ خَيْرٍ فَقِيرٌ)',
                    reference: '📖 Surah Al-Qasas 28:24',
                  ),
                  const SizedBox(height: 20),
                  _buildDhikrItem(
                    number: '5️⃣',
                    title: 'Relief & Expansion (Very Powerful)',
                    dhikr: '📖 Surah Ad-Duḥā (93) × 7\n📖 Surah Al-Inshirāḥ (94) × 7\n\n👉 Order is important: Ad-Duḥā → Al-Inshirāḥ\n\nAfter finishing, make this duʿā:\n\nRabbi-shraḥ lī ṣadrī, wa yassir lī amrī, warzuqnī rizqan ḥalālan ṭayyiban\n\n"O Allah, open my chest, make my affairs easy, and grant me pure halal provision."\n\n➡️ Then clearly mention: job, money, wedding needs, stability.',
                    reference: null,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Daytime Routine Section
              _buildSection(
                title: '☀️ DAYTIME ROUTINE (Anytime – While Working / Job Searching)',
                children: [
                  _buildDhikrItem(
                    number: '6️⃣',
                    title: 'Salawāt on the Prophet ﷺ',
                    dhikr: 'Allāhumma ṣalli ʿalā Muḥammad × 100',
                    reference: '📌 Removes blocks, brings acceptance of duʿā.',
                  ),
                  const SizedBox(height: 20),
                  _buildDhikrItem(
                    number: '7️⃣',
                    title: 'Dhikr for Wealth & Independence',
                    dhikr: 'Yā Ghaniyy, Yā Mughnī × 100',
                    reference: null,
                  ),
                  const SizedBox(height: 20),
                  _buildDhikrItem(
                    number: '8️⃣',
                    title: 'Tawakkul Dhikr (For Anxiety & Fear)',
                    dhikr: 'Lā ḥawla wa lā quwwata illā billāh × 100',
                    reference: '📌 Brings unexpected openings.',
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Evening Routine Section
              _buildSection(
                title: '🌙 EVENING ROUTINE (After Maghrib or ʿIshāʾ) — 10 Minutes',
                children: [
                  _buildDhikrItem(
                    number: '9️⃣',
                    title: 'Protection & Stability',
                    dhikr: 'Hasbiyallāhu lā ilāha illā Huwa × 7',
                    reference: '📖 Surah At-Tawbah 9:129',
                  ),
                  const SizedBox(height: 20),
                  _buildDhikrItem(
                    number: '🔟',
                    title: 'Short Duʿā for Job & Wealth',
                    dhikr: 'Allāhumma ikfinī bi-ḥalālika ʿan ḥarāmik,\nwa aghninī bifaḍlika ʿamman siwāk',
                    reference: '"O Allah, suffice me with what You made halal and enrich me by Your bounty from needing anyone else."',
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Friday Special Section
              _buildSection(
                title: '🌟 FRIDAY SPECIAL (Highly Recommended)',
                content: '🕰️ After ʿAsr until Maghrib\n\nRepeat your main duʿās\n\nEspecially:\n• Rabbi innī limā anzalta…\n• Allāhumma ikfinī bi-ḥalālika…\n\n📌 This time is guaranteed for acceptance.',
              ),

              const SizedBox(height: 30),

              // Daily Action Plan Section
              _buildSection(
                title: '🕊️ DAILY ACTION PLAN (VERY IMPORTANT)',
                content: 'Duʿā without action delays results.\n\n✅ Apply to 3–5 jobs daily\n✅ Update CV honestly (no exaggeration)\n✅ Network via LinkedIn / WhatsApp\n✅ Trust Allah\'s timing',
              ),

              const SizedBox(height: 30),

              // Sadāqah Rule Section
              _buildSection(
                title: '🌸 SADĀQAH RULE',
                content: 'Give small sadaqah daily or weekly (even 5 AED).\n\n📌 Intention matters more than amount.',
              ),

              const SizedBox(height: 30),

              // Mindset Section
              _buildSection(
                title: '🧠 MINDSET (DO NOT SKIP)',
                content: '❌ Don\'t say: "I\'m unlucky"\n✅ Say: "Allah is arranging something better for me."',
              ),

              const SizedBox(height: 30),

              // Summary Section
              _buildSection(
                title: '📌 SUMMARY (SAVE THIS LINE)',
                content: 'Consistency + Halal Effort + Tawakkul = Open Doors',
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
      // Bottom Counter as Bottom Navigation Bar
      bottomNavigationBar: _buildBottomCounter(),
    );
  }

  Widget _buildBottomCounter() {
    return SafeArea(
      top: false,
      child: Container(
        height: 80,
        color: Colors.black,
        child: Row(
          children: [
            Expanded(
              flex: 8,
              child: Center(
                child: Text(
                  currentCount.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 48,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: GestureDetector(
                onTap: _resetCounter,
                child: Center(
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 1.5,
                      ),
                    ),
                    child: const Icon(
                      Icons.refresh,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 10,
              child: GestureDetector(
                onTap: _incrementCounter,
                child: Center(
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: const Icon(
                      Icons.add,
                      color: Colors.black,
                      size: 32,
                    ),
                  ),
                ),
              ),
            ),
          ],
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
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.02),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.white.withOpacity(0.05),
        ),
      ),
      child: Row(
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
    );
  }
}