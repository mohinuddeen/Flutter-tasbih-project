// FajrRoutinePage.dart
import 'package:flutter/material.dart';

class FajrRoutinePage extends StatefulWidget {
  const FajrRoutinePage({super.key});

  @override
  State<FajrRoutinePage> createState() => _FajrRoutinePageState();
}

class _FajrRoutinePageState extends State<FajrRoutinePage> {
  int currentStep = 0;

  final List<FajrStep> fajrSteps = [
    FajrStep(
      title: '🌅 Wake with Intention',
      description: 'Start your day with the right intention',
      instruction: 'Say: "Ya Allah, I wake to seek Your help and closeness."',
      targetCount: 1,
      unit: 'time',
    ),
    FajrStep(
      title: '📿 Istighfār',
      description: 'Seek forgiveness for blessings',
      instruction: 'Say: "Astaghfirullāh"',
      targetCount: 100,
      unit: 'times',
      reference:
          '"...and He will provide for you from where you do not expect." (Qur\'an 65:2-3)',
    ),
    FajrStep(
      title: '📖 Sūrah Al-Fath',
      description: 'Open doors of ease and success',
      instruction: 'Recite Sūrah Al-Fath',
      targetCount: 1,
      unit: 'time',
    ),
    FajrStep(
      title: '🤲 Personal Duʿā',
      description: 'Ask in your own words',
      instruction: 'Pray for:\n• Good job\n• Halal rizq\n• Peace & confidence',
      targetCount: 3,
      unit: 'items',
      reference: 'This is the strongest part',
    ),
    FajrStep(
      title: '🕌 Fajr Prayer',
      description: 'Sunnah + Farḍ prayers',
      instruction: 'Pray calmly and unhurried',
      targetCount: 1,
      unit: 'time',
    ),
    FajrStep(
      title: '📿 Morning Dhikr',
      description: 'Complete the morning remembrance',
      instruction: 'Subḥānallāh × 33\nAlḥamdulillāh × 33\nAllāhu Akbar × 34',
      targetCount: 100,
      unit: 'total',
    ),
    FajrStep(
      title: '📖 Sūrah Yā-Sīn',
      description: 'Blessings for the day',
      instruction: 'Recite Sūrah Yā-Sīn',
      targetCount: 1,
      unit: 'time',
    ),
    FajrStep(
      title: '🤲 Duʿā for Rizq',
      description: 'Ask for blessings in sustenance',
      instruction: 'Say: "Allāhumma yassir lī amrī\nwa bārik lī fī rizqī"',
      targetCount: 7,
      unit: 'times',
    ),
    FajrStep(
      title: '🧘 Quiet Reflection',
      description: 'Sit in remembrance after Fajr',
      instruction:
          '5-10 minutes of:\n• Quiet reflection\n• Light Qur\'an/dhikr\n• No phone',
      targetCount: 5,
      unit: 'minutes',
      reference: 'Reward like Hajj & ʿUmrah',
    ),
  ];

  void _nextStep() {
    if (currentStep < fajrSteps.length - 1) {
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
        title: Text(
          'Fajr Routine',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress Indicator
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white10,
                border: Border(bottom: BorderSide(color: Colors.white12)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Step ${currentStep + 1}/${fajrSteps.length}',
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                      Text(
                        '${((currentStep + 1) / fajrSteps.length * 100).toInt()}%',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: (currentStep + 1) / fajrSteps.length,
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
                padding: EdgeInsets.all(20),
                child: StepContent(
                  step: fajrSteps[currentStep],
                  stepNumber: currentStep + 1,
                ),
              ),
            ),

            // Navigation Buttons
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white10,
                border: Border(top: BorderSide(color: Colors.white12)),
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
                        disabledBackgroundColor: Colors.white54,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(color: Colors.white12),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.arrow_back, size: 18),
                          SizedBox(width: 8),
                          Text('Previous'),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: currentStep < fajrSteps.length - 1
                          ? _nextStep
                          : () {
                              Navigator.pop(context);
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            currentStep < fajrSteps.length - 1
                                ? 'Next'
                                : 'Finish',
                          ),
                          if (currentStep < fajrSteps.length - 1)
                            SizedBox(width: 8),
                          if (currentStep < fajrSteps.length - 1)
                            Icon(Icons.arrow_forward, size: 18),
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

class StepContent extends StatefulWidget {
  final FajrStep step;
  final int stepNumber;

  const StepContent({super.key, required this.step, required this.stepNumber});

  @override
  State<StepContent> createState() => _StepContentState();
}

class _StepContentState extends State<StepContent> {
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
          padding: EdgeInsets.all(16),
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
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: Center(
                      child: Text(
                        '${widget.stepNumber}',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.step.title,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Text(
                widget.step.description,
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ],
          ),
        ),

        SizedBox(height: 24),

        // Instruction
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Instruction',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 12),
              Text(
                widget.step.instruction,
                style: TextStyle(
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
          SizedBox(height: 24),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white12),
            ),
            child: Column(
              children: [
                // Progress bar
                if (widget.step.targetCount > 1)
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Progress',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '$currentCount/${widget.step.targetCount} ${widget.step.unit}',
                            style: TextStyle(color: Colors.white, fontSize: 14),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: progress,
                        backgroundColor: Colors.white10,
                        color: isComplete ? Colors.green : Colors.white,
                        minHeight: 6,
                      ),
                      SizedBox(height: 4),
                      Text(
                        '${(progress * 100).toInt()}%',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                      SizedBox(height: 20),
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
                    SizedBox(height: 20),

                    // Counter Controls
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Reset Button

                        // Decrement Button
                        _buildCounterButton(
                          icon: Icons.remove,
                          onPressed: decrement,
                          enabled: currentCount > 0,
                        ),
                        SizedBox(width: 20),
                        ElevatedButton(
                          onPressed: reset,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white10,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: BorderSide(color: Colors.white12),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                          ),
                          child: Text('Reset'),
                        ),
                        SizedBox(width: 20),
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
          SizedBox(height: 24),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lightbulb_outline, color: Colors.white70, size: 20),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.step.reference!,
                    style: TextStyle(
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

        SizedBox(height: 20),

        // Completion Message
        if (isComplete && widget.step.targetCount > 1)
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.green.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Completed! ${widget.step.targetCount} ${widget.step.unit} done.',
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildCounterButton({
    required IconData icon,
    required VoidCallback onPressed,
    required bool enabled,
  }) {
    return Container(
      width: 70,
      height: 70,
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

class FajrStep {
  final String title;
  final String description;
  final String instruction;
  final int targetCount;
  final String unit;
  final String? reference;

  FajrStep({
    required this.title,
    required this.description,
    required this.instruction,
    required this.targetCount,
    required this.unit,
    this.reference,
  });
}
