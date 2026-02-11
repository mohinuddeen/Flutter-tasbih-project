// IshaRoutinePage.dart
import 'package:flutter/material.dart';

class IshaRoutinePage extends StatefulWidget {
  const IshaRoutinePage({super.key});

  @override
  State<IshaRoutinePage> createState() => _IshaRoutinePageState();
}

class _IshaRoutinePageState extends State<IshaRoutinePage> {
  int currentStep = 0;

  final List<IshaStep> ishaSteps = [
    IshaStep(
      title: '🌙 Night Begins',
      description: 'Pray before midnight or one-third of night',
      instruction: 'Make intention: "I intend to pray 4 rak\'ahs of Isha prayer for Allah"',
      targetCount: 1,
      unit: 'intention',
      reference: 'Best time: First third of the night',
    ),
    IshaStep(
      title: '📿 Sunnah Before',
      description: '4 rak\'ahs recommended',
      instruction: 'Pray 4 rak\'ahs Sunnah (2 sets of 2)\nFocus on night recitation',
      targetCount: 4,
      unit: 'rak\'ahs',
      reference: 'The Prophet ﷺ said: "Between every two calls (to prayer) there is a prayer"',
    ),
    IshaStep(
      title: '🕌 Isha Farḍ',
      description: '4 rak\'ahs obligatory prayer',
      instruction: 'Rak\'ah 1-2: Al-Fatiha + Medium/Long Surah\nRak\'ah 3-4: Al-Fatiha only\nTake time in Qunut (optional)',
      targetCount: 4,
      unit: 'rak\'ahs',
    ),
    IshaStep(
      title: '📿 Sunnah After',
      description: '2 rak\'ahs highly emphasized',
      instruction: 'Pray 2 rak\'ahs Sunnah\nMake long dua in sujood',
      targetCount: 2,
      unit: 'rak\'ahs',
      reference: 'Whoever prays 2 rak\'ahs after Isha, it is written for him as if he prayed Tahajjud',
    ),
    IshaStep(
      title: '📖 Witr Prayer',
      description: 'Final prayer of the day',
      instruction: 'Pray 3 rak\'ahs Witr\nSpecial du\'a in last rak\'ah (Qunut)\nCan pray 1, 3, 5, 7, or 9 rak\'ahs',
      targetCount: 3,
      unit: 'rak\'ahs',
      reference: 'Witr is the seal of night prayers',
    ),
    IshaStep(
      title: '🤲 Night Istighfār',
      description: 'Seeking forgiveness before sleep',
      instruction: 'Say: "Astaghfirullāh al-\'Aẓīm" with reflection',
      targetCount: 100,
      unit: 'times',
    ),
    IshaStep(
      title: '📚 Night Adhkar',
      description: 'Protection until morning',
      instruction: 'Recite:\n• Ayat al-Kursi × 1\n• Last 3 Surahs (Al-Ikhlas, Al-Falaq, An-Nas) × 3 each\n• Surah Al-Mulk',
      targetCount: 8,
      unit: 'items',
      reference: 'These will protect you and intercede for you',
    ),
    IshaStep(
      title: '✨ Evening Tasbīḥ',
      description: 'Final remembrance of the day',
      instruction: 'Subḥānallāh × 33\nAlḥamdulillāh × 33\nAllāhu Akbar × 34\nLā ilāha illallāh × 100',
      targetCount: 200,
      unit: 'total',
    ),
    IshaStep(
      title: '🤲 Duʿā Before Sleep',
      description: 'Supplications for peaceful night',
      instruction: 'Say: "Bismika Rabbi waḍa\'tu janbī, wa bika arfa\'uhu" (In Your name I lay down and in Your name I rise)',
      targetCount: 3,
      unit: 'times',
      reference: 'Whoever says this and dies that night, will die on Fitrah',
    ),
    IshaStep(
      title: '🛌 Sleep Intention',
      description: 'Prepare for rest and night worship',
      instruction: 'Make intention for:\n• Tahajjud if you wake up\n• Good dreams\n• Protection during sleep\n• Early Fajr',
      targetCount: 4,
      unit: 'intentions',
    ),
  ];

  void _nextStep() {
    if (currentStep < ishaSteps.length - 1) {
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
          'Isha Routine',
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
        child: Column(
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
                      'Step ${currentStep + 1}/${ishaSteps.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      '${((currentStep + 1) / ishaSteps.length * 100).toInt()}%',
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
                  value: (currentStep + 1) / ishaSteps.length,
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
              child: IshaStepContent(
                step: ishaSteps[currentStep],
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
                    onPressed: currentStep < ishaSteps.length - 1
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
                        Text(currentStep < ishaSteps.length - 1 ? 'Next' : 'Finish'),
                        if (currentStep < ishaSteps.length - 1)
                          const SizedBox(width: 8),
                        if (currentStep < ishaSteps.length - 1)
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

class IshaStepContent extends StatefulWidget {
  final IshaStep step;
  final int stepNumber;

  const IshaStepContent({
    super.key,
    required this.step,
    required this.stepNumber,
  });

  @override
  State<IshaStepContent> createState() => _IshaStepContentState();
}

class _IshaStepContentState extends State<IshaStepContent> {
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

        // Special Notes for Isha
        if (widget.stepNumber == 1) ...[
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.deepPurple.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.deepPurple.withOpacity(0.3)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Important Note about Isha',
                  style: TextStyle(
                    color: Colors.deepPurple,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '• Can pray until midnight\n• Best in first third of night\n• Completes the 5 daily prayers\n• Preparation for Tahajjud',
                  style: TextStyle(
                    color: Colors.purpleAccent,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],

        // Witr Prayer Importance
        if (widget.stepNumber == 5) ...[
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.teal.withOpacity(0.3)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Importance of Witr Prayer',
                  style: TextStyle(
                    color: Colors.teal,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '• Seal of night prayers\n• Minimum 1 rak\'ah\n• Best to pray 3 rak\'ahs\n• Can make Qunut dua\n• Last prayer of the day',
                  style: TextStyle(
                    color: Colors.tealAccent,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],

        // Night Protection
        if (widget.stepNumber == 7) ...[
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blueGrey.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blueGrey.withOpacity(0.3)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Night Protection Duas',
                  style: TextStyle(
                    color: Colors.blueGrey,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '• Surah Al-Mulk: Intercedes for reader\n• Last 3 Surahs: Protection from evil\n• Ayat al-Kursi: Angels protect you\n• Sleeping dua: Die on Fitrah if you die that night',
                  style: TextStyle(
                    color: Colors.blueGrey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],

        // Tahajjud Preparation
        if (widget.stepNumber == 10) ...[
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.amber.withOpacity(0.3)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tahajjud Preparation',
                  style: TextStyle(
                    color: Colors.amber,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '• Make intention before sleep\n• Drink water before sleeping\n• Set alarm for last third of night\n• Sleep on right side\n• Keep wudu if possible',
                  style: TextStyle(
                    color: Colors.amberAccent,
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

// Separate class for Isha steps
class IshaStep {
  final String title;
  final String description;
  final String instruction;
  final int targetCount;
  final String unit;
  final String? reference;

  IshaStep({
    required this.title,
    required this.description,
    required this.instruction,
    required this.targetCount,
    required this.unit,
    this.reference,
  });
}