// AsarRoutinePage.dart
import 'package:flutter/material.dart';

class AsarRoutinePage extends StatefulWidget {
  const AsarRoutinePage({super.key});

  @override
  State<AsarRoutinePage> createState() => _AsarRoutinePageState();
}

class _AsarRoutinePageState extends State<AsarRoutinePage> {
  int currentStep = 0;

  final List<AsarStep> asarSteps = [
    AsarStep(
      title: '🕌 Prepare for Prayer',
      description: 'Make intention and perform wudu',
      instruction:
          'Say: "I intend to pray 4 rak\'ahs of Asar prayer for Allah"',
      targetCount: 1,
      unit: 'intention',
    ),
    AsarStep(
      title: '📿 Before Asar Sunnah',
      description: 'Optional but recommended',
      instruction:
          'Pray 4 rak\'ahs (2 sets of 2)\nwith focus and concentration',
      targetCount: 4,
      unit: 'rak\'ahs',
      reference:
          'The Prophet ﷺ said: "May Allah have mercy on one who prays 4 rak\'ahs before Asar"',
    ),
    AsarStep(
      title: '🕌 Asar Farḍ',
      description: '4 rak\'ahs obligatory prayer',
      instruction:
          'Pray calmly\nTake time in ruku and sujood\nFocus on khushu\' (humility)',
      targetCount: 4,
      unit: 'rak\'ahs',
      reference:
          'Whoever misses Asar prayer, it is as if he lost his family and property',
    ),
    AsarStep(
      title: '🤲 Istighfār After Prayer',
      description: 'Seek forgiveness immediately',
      instruction:
          'Say: "Astaghfirullāh al-\'Aẓīm alladhī lā ilāha illā Huwal-Ḥayyul-Qayyūm wa atūbu ilayh"',
      targetCount: 3,
      unit: 'times',
    ),
    AsarStep(
      title: '📖 Sūrah Al-Ikhlāṣ',
      description: 'Equal to one-third of Qur\'an',
      instruction: 'Recite Sūrah Al-Ikhlāṣ (Qul Huwallāhu Aḥad)',
      targetCount: 3,
      unit: 'times',
      reference: 'Reciting it 3 times equals the whole Qur\'an',
    ),
    AsarStep(
      title: '✨ Evening Dhikr',
      description: 'Remembrance for afternoon',
      instruction:
          'Subḥānallāh × 33\nAlḥamdulillāh × 33\nAllāhu Akbar × 33\nLā ilāha illallāh × 33',
      targetCount: 132,
      unit: 'total',
      reference:
          'Whoever says this after every prayer, his sins will be forgiven',
    ),
    AsarStep(
      title: '🤲 Duʿā for Protection',
      description: 'Seeking Allah\'s protection',
      instruction:
          'Say: "Allāhumma innī a\'ūdhu bika min dhālika" (O Allah, I seek refuge in You from that)',
      targetCount: 7,
      unit: 'times',
    ),
    AsarStep(
      title: '🕯 Light of Asar',
      description: 'Special time for acceptance',
      instruction:
          'Make personal du\'a for:\n• Forgiveness\n• Protection\n• Rizq\n• Guidance',
      targetCount: 5,
      unit: 'minutes',
      reference: 'The time of Asar is when doors of heaven are opened',
    ),
  ];

  void _nextStep() {
    if (currentStep < asarSteps.length - 1) {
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
          'Asar Routine',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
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
                        'Step ${currentStep + 1}/${asarSteps.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        '${((currentStep + 1) / asarSteps.length * 100).toInt()}%',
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
                    value: (currentStep + 1) / asarSteps.length,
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
                child: AsarStepContent(
                  step: asarSteps[currentStep],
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
                      onPressed: currentStep < asarSteps.length - 1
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
                          Text(
                            currentStep < asarSteps.length - 1
                                ? 'Next'
                                : 'Finish',
                          ),
                          if (currentStep < asarSteps.length - 1)
                            const SizedBox(width: 8),
                          if (currentStep < asarSteps.length - 1)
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

class AsarStepContent extends StatefulWidget {
  final AsarStep step;
  final int stepNumber;

  const AsarStepContent({
    super.key,
    required this.step,
    required this.stepNumber,
  });

  @override
  State<AsarStepContent> createState() => _AsarStepContentState();
}

class _AsarStepContentState extends State<AsarStepContent> {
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
                style: const TextStyle(color: Colors.white70, fontSize: 16),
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
                        color: isComplete
                            ? Colors.green.withOpacity(0.1)
                            : Colors.white10,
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
                const Icon(Icons.info_outline, color: Colors.white70, size: 20),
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
                const Icon(Icons.check_circle, color: Colors.green),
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

        // Special Notes for Asar
        if (widget.stepNumber == 3) ...[
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.orange.withOpacity(0.3)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Important Note about Asar',
                  style: TextStyle(
                    color: Colors.orange,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '• Asar is the "Middle Prayer" mentioned in Quran\n• Best time to pray is early in its time\n• Missing it intentionally is a major sin\n• Angels witness this prayer',
                  style: TextStyle(color: Colors.orangeAccent, fontSize: 14),
                ),
              ],
            ),
          ),
        ],

        // Benefits of Dhikr
        if (widget.stepNumber == 6) ...[
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.purple.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.purple.withOpacity(0.3)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Benefits of Evening Dhikr',
                  style: TextStyle(
                    color: Colors.purple,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '• Forgiveness of sins\n• Protection until evening\n• Angels pray for you\n• Removes anxiety and stress',
                  style: TextStyle(color: Colors.purpleAccent, fontSize: 14),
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
        border: Border.all(color: enabled ? Colors.white : Colors.white10),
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

// Separate class for Asar steps
class AsarStep {
  final String title;
  final String description;
  final String instruction;
  final int targetCount;
  final String unit;
  final String? reference;

  AsarStep({
    required this.title,
    required this.description,
    required this.instruction,
    required this.targetCount,
    required this.unit,
    this.reference,
  });
}
