import 'package:flutter/material.dart';

class DailyForgivenessPage extends StatelessWidget {
  const DailyForgivenessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text(
          '🌧️ Daily Forgiveness Routine',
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
        child:SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Subtitle
            const Text(
              'For Cleansing the Heart, Removing Sins & Returning to Allah',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // Intention Section
            _buildSection(
              title: '🕊️ INTENTION (NIYYAH)',
              content: '(Once daily)\n\n"Ya Allah, I sincerely seek Your forgiveness for all my sins — known and unknown — and I intend to return to You."',
            ),

            const SizedBox(height: 30),

            // Morning Forgiveness Routine Section
            _buildSection(
              title: '🌅 MORNING FORGIVENESS ROUTINE (After Fajr) — 10–15 Minutes',
              children: [
                _buildDhikrItem(
                  number: '1️⃣',
                  title: 'Istighfār (Core Practice)',
                  dhikr: 'Astaghfirullāh × 100',
                  reference: '📖 "Seek forgiveness of your Lord. Indeed, He is Most Forgiving."\n(Qur\'an 71:10)',
                ),
                const SizedBox(height: 20),
                _buildDhikrItem(
                  number: '2️⃣',
                  title: 'Sayyidul Istighfār (Best Duʿā for Forgiveness)',
                  dhikr: 'Recite once with certainty:\n\nAllāhumma anta Rabbī, lā ilāha illā anta,\nkhalaqtanī wa anā ʿabduka,\nwa anā ʿalā ʿahdika wa waʿdika mastataʿtu,\naʿūdhu bika min sharri mā ṣanaʿtu,\nabūʾu laka biniʿmatika ʿalayya,\nwa abūʾu bidhanbī,\nfaghfir lī fa-innahū lā yaghfiru adh-dhunūba illā anta.',
                  reference: '📖 Whoever says this in the morning with conviction and dies that day will enter Jannah (Bukhari).',
                ),
                const SizedBox(height: 20),
                _buildDhikrItem(
                  number: '3️⃣',
                  title: 'Qur\'anic Duʿā for Forgiveness',
                  dhikr: 'Rabbanā ẓalamnā anfusanā wa illam taghfir lanā wa tarḥamnā lanakūnanna mina al-khāsirīn',
                  reference: '(Qur\'an 7:23)',
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Daytime Practices Section
            _buildSection(
              title: '☀️ DAYTIME PRACTICES FOR FORGIVENESS',
              children: [
                _buildDhikrItem(
                  number: '4️⃣',
                  title: 'Continuous Istighfār',
                  dhikr: 'Anytime during the day:\n\nAstaghfirullāh\n\nAstaghfirullāh wa atūbu ilayh',
                  reference: '📌 Prophet ﷺ sought forgiveness 70–100 times daily.',
                ),
                const SizedBox(height: 20),
                _buildDhikrItem(
                  number: '5️⃣',
                  title: 'Tawbah with the Heart (Not Just Tongue)',
                  dhikr: 'Whenever a sin happens:\n\n1. Stop the sin\n2. Feel regret\n3. Ask Allah to forgive\n4. Intend not to return',
                  reference: '📖 This is true tawbah.',
                ),
                const SizedBox(height: 20),
                _buildDhikrItem(
                  number: '6️⃣',
                  title: 'Good Deeds Erase Sins',
                  dhikr: 'Do one intentional good deed daily:\n\n• Help someone\n• Smile sincerely\n• Give small sadaqah\n• Pray extra rak‘ah',
                  reference: '📖 "Indeed, good deeds erase bad deeds." (Qur\'an 11:114)',
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Evening Forgiveness Routine Section
            _buildSection(
              title: '🌙 EVENING FORGIVENESS ROUTINE (After Maghrib or ʿIshāʾ) — 10 Minutes',
              children: [
                _buildDhikrItem(
                  number: '7️⃣',
                  title: 'Istighfār',
                  dhikr: 'Astaghfirullāh × 100',
                  reference: null,
                ),
                const SizedBox(height: 20),
                _buildDhikrItem(
                  number: '8️⃣',
                  title: 'Forgiveness Duʿā',
                  dhikr: 'Allāhumma\'ghfir lī dhanbī kullah,\ndiqqahū wa jillah,\nawwaluhū wa ākhirah,\nʿalāniyatahū wa sirrah.\n\nO Allah, forgive all my sins — small and great, first and last, open and hidden.',
                  reference: null,
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Before Sleep Section
            _buildSection(
              title: '🌌 BEFORE SLEEP — 5 Minutes',
              children: [
                _buildDhikrItem(
                  number: '9️⃣',
                  title: 'Daily Self-Accountability (Muhāsabah)',
                  dhikr: 'Ask yourself honestly:\n\n• What sins did I commit today?\n• Did I hurt anyone?\n• Did I delay a prayer?\n\n➡️ Ask Allah for forgiveness by name, sincerely.',
                  reference: null,
                ),
                const SizedBox(height: 20),
                _buildDhikrItem(
                  number: '🔟',
                  title: 'Sleep with Forgiveness',
                  dhikr: 'Allāhumma innaka ʿafuwwun tuḥibbul-ʿafwa faʿfu ʿannī',
                  reference: '📌 Sunnah duʿā for forgiveness.',
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Powerful Weekly Practices Section
            _buildSection(
              title: '🌿 POWERFUL WEEKLY PRACTICES FOR FORGIVENESS',
              content: '✅ Night Prayer (Tahajjud)\nEven 2 rak‘ah once a week\n📖 Allah descends and says:\n"Who is seeking forgiveness that I may forgive him?"\n\n✅ Fast Mondays or Thursdays (If Able)\n📖 Deeds are raised and sins forgiven.\n\n✅ Forgive Others\nSay from the heart:\n"I forgive for the sake of Allah."\n📖 Allah forgives those who forgive others.',
            ),

            const SizedBox(height: 30),

            // Major Blockers Section
            _buildSection(
              title: '🚫 MAJOR BLOCKERS TO FORGIVENESS',
              content: 'Avoid:\n\n• Persisting in sin without regret\n• Arrogance\n• Backbiting\n• Oppression of others\n\n📌 If you wrong someone → seek their forgiveness.',
            ),

            const SizedBox(height: 30),

            // Summary Section
            _buildSection(
              title: '📌 SUMMARY (SAVE THIS)',
              content: 'Istighfār cleans the heart\n\nTawbah restores closeness\n\nGood deeds erase sins\n\nForgiving others invites Allah\'s forgiveness\n\nConsistency matters more than quantity',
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