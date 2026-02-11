// MaghribRoutinePage.dart
import 'package:flutter/material.dart';

class MaghribRoutinePage extends StatefulWidget {
  const MaghribRoutinePage({super.key});

  @override
  State<MaghribRoutinePage> createState() => _MaghribRoutinePageState();
}

class _MaghribRoutinePageState extends State<MaghribRoutinePage> {
  int currentStep = 0;

  final List<MaghribStep> maghribSteps = [
    MaghribStep(
      title: '🌅 Sunset Time',
      description: 'Pray immediately after sunset',
      instruction: 'Make intention: "I intend to pray 3 rak\'ahs of Maghrib prayer for Allah"',
      targetCount: 1,
      unit: 'intention',
      reference: 'Maghrib should be prayed immediately when time begins',
    ),
    MaghribStep(
      title: '📿 Sunnah Before',
      description: '2 rak\'ahs recommended',
      instruction: 'Pray 2 rak\'ahs Sunnah\nFocus on recitation in first rak\'ah',
      targetCount: 2,
      unit: 'rak\'ahs',
      reference: 'The Prophet ﷺ never missed 2 rak\'ahs before Maghrib',
    ),
    MaghribStep(
      title: '🕌 Maghrib Farḍ',
      description: '3 rak\'ahs obligatory prayer',
      instruction: 'Rak\'ah 1: Al-Fatiha + Long Surah\nRak\'ah 2: Al-Fatiha + Medium Surah\nRak\'ah 3: Al-Fatiha only',
      targetCount: 3,
      unit: 'rak\'ahs',
    ),
    MaghribStep(
      title: '📿 Sunnah After',
      description: '2 rak\'ahs highly recommended',
      instruction: 'Pray 2 rak\'ahs Sunnah\nTake time in prostration',
      targetCount: 2,
      unit: 'rak\'ahs',
      reference: 'Whoever prays 2 rak\'ahs after Maghrib, his sins will be forgiven',
    ),
    MaghribStep(
      title: '🤲 Evening Istighfār',
      description: 'Seeking forgiveness at day\'s end',
      instruction: 'Say: "Astaghfirullāh" from the bottom of your heart',
      targetCount: 100,
      unit: 'times',
    ),
    MaghribStep(
      title: '📖 Evening Adhkar',
      description: 'Protection for the night',
      instruction: 'Recite:\n• Ayat al-Kursi × 1\n• Last 2 verses of Surah Al-Baqarah × 1\n• Surah Al-Ikhlas × 3',
      targetCount: 5,
      unit: 'items',
      reference: 'These will protect you until morning',
    ),
    MaghribStep(
      title: '✨ Tasbīḥ After Maghrib',
      description: 'Evening remembrance',
      instruction: 'Subḥānallāh × 33\nAlḥamdulillāh × 33\nAllāhu Akbar × 33\nLā ilāha illallāh × 10',
      targetCount: 109,
      unit: 'total',
    ),
    MaghribStep(
      title: '🤲 Duʿā for Night Protection',
      description: 'Seeking Allah\'s protection',
      instruction: 'Say: "Allāhumma bismika amūtu wa aḥyā" (O Allah, in Your name I die and I live)',
      targetCount: 3,
      unit: 'times',
      reference: 'Whoever says this will be protected all night',
    ),
    MaghribStep(
      title: '🌙 Night Begins',
      description: 'Make intention for night worship',
      instruction: 'Plan for:\n• Isha prayer\n• Tahajjud intention\n• Night Quran recitation',
      targetCount: 1,
      unit: 'plan',
    ),
  ];

  void _nextStep() {
    if (currentStep < maghribSteps.length - 1) {
      setState(() {
        currentStep++;
      });
    }
  }

  void _previousStep() {
    if (currentStep > 0) {
      setState(() {
        currentStep--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text(
          'Maghrib Routine',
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
        child:Column(
        children: [
          // Progress Indicator
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white10,
              border: const Border(bottom: BorderSide(color: Colors.white12)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Step ${currentStep + 1}/${maghribSteps.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      '${((currentStep + 1) / maghribSteps.length * 100).toInt()}%',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: (currentStep + 1) / maghribSteps.length,
                  backgroundColor: Colors.white10,
                  color: Colors.white,
                  minHeight: 4,
                ),
              ],
            ),
          ),

          // Current Step Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: MaghribStepContent(
                step: maghribSteps[currentStep],
                stepNumber: currentStep + 1,
              ),
            ),
          ),

          // Navigation Buttons
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white10,
              border: const Border(top: BorderSide(color: Colors.white12)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: currentStep > 0 ? _previousStep : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white10,
                      foregroundColor: Colors.white,
                      disabledForegroundColor: Colors.white30,
                      disabledBackgroundColor: Colors.white24,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: const BorderSide(color: Colors.white12),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.arrow_back, size: 18),
                        SizedBox(width: 8),
                        Text('Previous'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: currentStep < maghribSteps.length - 1
                        ? _nextStep
                        : () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(currentStep < maghribSteps.length - 1 ? 'Next' : 'Finish'),
                        if (currentStep < maghribSteps.length - 1)
                          const SizedBox(width: 8),
                        if (currentStep < maghribSteps.length - 1)
                          const Icon(Icons.arrow_forward, size: 18),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      ),
    );
  }
}

class MaghribStepContent extends StatefulWidget {
  final MaghribStep step;
  final int stepNumber;

  const MaghribStepContent({
    super.key,
    required this.step,
    required this.stepNumber,
  });

  @override
  State<MaghribStepContent> createState() => _MaghribStepContentState();
}

class _MaghribStepContentState extends State<MaghribStepContent> {
  int currentCount = 0;

  @override
  void initState() {
    super.initState();
    currentCount = 0;
  }

  void increment() {
    setState(() {
      if (currentCount < widget.step.targetCount) {
        currentCount++;
      }
    });
  }

  void decrement() {
    setState(() {
      if (currentCount > 0) {
        currentCount--;
      }
    });
  }

  void reset() {
    setState(() {
      currentCount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final progress = widget.step.targetCount > 0
        ? currentCount / widget.step.targetCount
        : 1.0;
    final isComplete = currentCount >= widget.step.targetCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Step Header
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: Center(
                      child: Text(
                        '${widget.stepNumber}',
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.step.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                widget.step.description,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Instruction
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Instruction',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                widget.step.instruction,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),

        // Counter (if target count > 1)
        if (widget.step.targetCount > 1) ...[
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white12),
            ),
            child: Column(
              children: [
                // Progress bar
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Progress',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '$currentCount/${widget.step.targetCount} ${widget.step.unit}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: progress,
                      backgroundColor: Colors.white10,
                      color: isComplete ? Colors.green : Colors.white,
                      minHeight: 6,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${(progress * 100).toInt()}%',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),

                // Counter
                Column(
                  children: [
                    // Large Count Display
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isComplete ? Colors.green.withOpacity(0.1) : Colors.white10,
                        border: Border.all(
                          color: isComplete ? Colors.green : Colors.white30,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '$currentCount',
                          style: TextStyle(
                            color: isComplete ? Colors.green : Colors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Counter Controls
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Decrement Button
                        _buildCounterButton(
                          icon: Icons.remove,
                          onPressed: decrement,
                          enabled: currentCount > 0,
                        ),
                        const SizedBox(width: 20),

                        // Reset Button
                        ElevatedButton(
                          onPressed: reset,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white10,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: const BorderSide(color: Colors.white12),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                          ),
                          child: const Text('Reset'),
                        ),
                        const SizedBox(width: 20),

                        // Increment Button
                        _buildCounterButton(
                          icon: Icons.add,
                          onPressed: increment,
                          enabled: currentCount < widget.step.targetCount,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],

        // Reference (if exists)
        if (widget.step.reference != null) ...[
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.info_outline,
                  color: Colors.white70,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.step.reference!,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],

        const SizedBox(height: 20),

        // Completion Message
        if (isComplete && widget.step.targetCount > 1)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.green.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Completed! ${widget.step.targetCount} ${widget.step.unit} done.',
                    style: const TextStyle(
                      color: Colors.green,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

        // Special Notes for Maghrib
        if (widget.stepNumber == 1) ...[
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.deepOrange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.deepOrange.withOpacity(0.3)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Important Note about Maghrib',
                  style: TextStyle(
                    color: Colors.deepOrange,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '• Pray immediately after sunset\n• Shortest prayer (3 rak\'ahs)\n• Time is very short (about 1 hour)\n• Angels witness this prayer',
                  style: TextStyle(
                    color: Colors.orangeAccent,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],

        // Benefits of Evening Dhikr
        if (widget.stepNumber == 6) ...[
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.indigo.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.indigo.withOpacity(0.3)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Benefits of Evening Dhikr',
                  style: TextStyle(
                    color: Colors.indigo,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '• Protection from night evils\n• Angels record your good deeds\n• Peaceful sleep\n• Barakah in morning',
                  style: TextStyle(
                    color: Colors.indigoAccent,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],

        // Maghrib Time Importance
        if (widget.stepNumber == 3) ...[
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue.withOpacity(0.3)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Why Pray Sunnah After Maghrib?',
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '• Completes the 5 daily prayers\n• Increases good deeds\n• Protection from evil\n• Closer to Allah\'s mercy',
                  style: TextStyle(
                    color: Colors.blueAccent,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildCounterButton({
    required IconData icon,
    required VoidCallback onPressed,
    required bool enabled,
  }) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: enabled ? Colors.white : Colors.white10,
        border: Border.all(
          color: enabled ? Colors.white : Colors.white10,
        ),
      ),
      child: IconButton(
        onPressed: enabled ? onPressed : null,
        icon: Icon(
          icon,
          color: enabled ? Colors.black : Colors.white30,
          size: 24,
        ),
        padding: EdgeInsets.zero,
      ),
    );
  }
}

// Separate class for Maghrib steps
class MaghribStep {
  final String title;
  final String description;
  final String instruction;
  final int targetCount;
  final String unit;
  final String? reference;

  MaghribStep({
    required this.title,
    required this.description,
    required this.instruction,
    required this.targetCount,
    required this.unit,
    this.reference,
  });
}