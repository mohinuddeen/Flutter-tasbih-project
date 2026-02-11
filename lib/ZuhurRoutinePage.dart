// ZuhurRoutinePage.dart
import 'package:flutter/material.dart';

class ZuhurRoutinePage extends StatefulWidget {
  const ZuhurRoutinePage({super.key});

  @override
  State<ZuhurRoutinePage> createState() => _ZuhurRoutinePageState();
}

class _ZuhurRoutinePageState extends State<ZuhurRoutinePage> {
  int currentStep = 0;

  final List<ZuhurStep> zuhurSteps = [
    ZuhurStep(
      title: '🕌 Prepare for Prayer',
      description: 'Make intention and perform wudu',
      instruction: 'Say: "I intend to pray 4 rak\'ahs of Zuhur prayer for Allah"',
      targetCount: 1,
      unit: 'intention',
    ),
    ZuhurStep(
      title: '📿 Sunnah Prayers',
      description: '4 rak\'ahs before Zuhur',
      instruction: 'Pray 4 rak\'ahs Sunnah with:\n• 2 salaams\n• Tahiyyat in final sitting',
      targetCount: 4,
      unit: 'rak\'ahs',
      reference: 'The Prophet ﷺ never missed these 4 rak\'ahs before Zuhur',
    ),
    ZuhurStep(
      title: '🕌 Zuhur Farḍ',
      description: '4 rak\'ahs obligatory prayer',
      instruction: 'Pray with concentration and calmness\nStand → Ruku → Sujood ×2\nRepeat for 4 rak\'ahs',
      targetCount: 4,
      unit: 'rak\'ahs',
    ),
    ZuhurStep(
      title: '📿 Sunnah After',
      description: '2 rak\'ahs after Zuhur',
      instruction: 'Pray 2 rak\'ahs Sunnah\nTake your time in sujood',
      targetCount: 2,
      unit: 'rak\'ahs',
      reference: 'Whoever prays 4 before Zuhur & 2 after, the Fire will not touch them',
    ),
    ZuhurStep(
      title: '🤲 Istighfār',
      description: 'Seek forgiveness after prayer',
      instruction: 'Say: "Astaghfirullāh"',
      targetCount: 100,
      unit: 'times',
    ),
    ZuhurStep(
      title: '📖 Ayat al-Kursi',
      description: 'Protection until next prayer',
      instruction: 'Recite Ayat al-Kursi (Qur\'an 2:255)',
      targetCount: 1,
      unit: 'time',
      reference: 'Whoever recites it after prayer will be under Allah\'s protection',
    ),
    ZuhurStep(
      title: '✨ Tasbīḥ',
      description: 'Glorify Allah 33 times each',
      instruction: 'Subḥānallāh × 33\nAlḥamdulillāh × 33\nAllāhu Akbar × 33',
      targetCount: 99,
      unit: 'total',
      reference: 'Lightens sins like foam on the sea',
    ),
    ZuhurStep(
      title: '🤲 Duʿā for Midday',
      description: 'Special afternoon supplication',
      instruction: 'Say: "Allāhumma bārik lī fī wuṣūlī\nwa bārik lī fī ṣalātī"',
      targetCount: 7,
      unit: 'times',
      reference: '"O Allah, bless me in my affairs and in my prayer"',
    ),
    ZuhurStep(
      title: '📚 Short Dhikr Session',
      description: '5 minutes of remembrance',
      instruction: 'Choose any:\n• La ilaha illallah × 100\n• Salawat × 100\n• Subhanallahi wa bihamdihi × 100',
      targetCount: 5,
      unit: 'minutes',
    ),
  ];

  void _nextStep() {
    if (currentStep < zuhurSteps.length - 1) {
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
          'Zuhur Routine',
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
                      'Step ${currentStep + 1}/${zuhurSteps.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      '${((currentStep + 1) / zuhurSteps.length * 100).toInt()}%',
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
                  value: (currentStep + 1) / zuhurSteps.length,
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
              child: ZuhurStepContent(
                step: zuhurSteps[currentStep],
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
                    onPressed: currentStep < zuhurSteps.length - 1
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
                        Text(currentStep < zuhurSteps.length - 1 ? 'Next' : 'Finish'),
                        if (currentStep < zuhurSteps.length - 1)
                          const SizedBox(width: 8),
                        if (currentStep < zuhurSteps.length - 1)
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

class ZuhurStepContent extends StatefulWidget {
  final ZuhurStep step;
  final int stepNumber;

  const ZuhurStepContent({
    super.key,
    required this.step,
    required this.stepNumber,
  });

  @override
  State<ZuhurStepContent> createState() => _ZuhurStepContentState();
}

class _ZuhurStepContentState extends State<ZuhurStepContent> {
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

        // Benefits Section for specific steps
        if (widget.stepNumber == 2) ...[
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
                  'Benefits of Sunnah Prayers',
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '• Fills shortcomings in fard prayers\n• Elevates rank in Paradise\n• Protection from Hellfire\n• Earns Allah\'s love',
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

// Separate class for Zuhur steps
class ZuhurStep {
  final String title;
  final String description;
  final String instruction;
  final int targetCount;
  final String unit;
  final String? reference;

  ZuhurStep({
    required this.title,
    required this.description,
    required this.instruction,
    required this.targetCount,
    required this.unit,
    this.reference,
  });
}