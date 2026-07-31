import 'package:flutter/material.dart';
import 'package:todolist/demo_buttons.dart';

class UIUpdatesDemo extends StatefulWidget {
  const UIUpdatesDemo({super.key});

  @override
  State<UIUpdatesDemo> createState() => _UIUpdatesDemoState();
}

class _UIUpdatesDemoState extends State<UIUpdatesDemo> {
  String _answer = '';
  bool _showTip = false;
  int _tapCount = 0;
  final TextEditingController _topicController = TextEditingController();
  String _topic = '';

  @override
  void dispose() {
    _topicController.dispose();
    super.dispose();
  }

  void _selectAnswer(String answer) {
    setState(() {
      _answer = answer;
    });
  }

  void _toggleTip() {
    setState(() {
      _showTip = !_showTip;
    });
  }

  void _incrementTap() {
    setState(() {
      _tapCount += 1;
    });
  }

  void _submitTopic() {
    setState(() {
      _topic = _topicController.text.trim();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'Every Flutter developer should have a basic understanding of Flutter\'s internals!',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 16),
              const Text(
                'Do you understand how Flutter updates UIs?',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              const DemoButtons(),
              const SizedBox(height: 32),
              Wrap(
                spacing: 12,
                children: [
                  ChoiceChip(
                    label: const Text('Yes'),
                    selected: _answer == 'Yes',
                    onSelected: (_) => _selectAnswer('Yes'),
                  ),
                  ChoiceChip(
                    label: const Text('No'),
                    selected: _answer == 'No',
                    onSelected: (_) => _selectAnswer('No'),
                  ),
                  ChoiceChip(
                    label: const Text('I\'m learning'),
                    selected: _answer == 'I\'m learning',
                    onSelected: (_) => _selectAnswer('I\'m learning'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Text(
                  _answer.isEmpty
                      ? 'Select an answer to share your understanding.'
                      : 'Your answer: $_answer',
                  key: ValueKey(_answer),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                onPressed: _toggleTip,
                icon: Icon(_showTip ? Icons.visibility_off : Icons.lightbulb),
                label: Text(_showTip ? 'Hide internals tip' : 'Show internals tip'),
              ),
              if (_showTip) ...[
                const SizedBox(height: 16),
                const Card(
                  elevation: 2,
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Text(
                      'Flutter rebuilds widgets when state changes. Stateful widgets preserve state across rebuilds, while stateless widgets are recreated from scratch.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 24),
              TextField(
                controller: _topicController,
                decoration: const InputDecoration(
                  labelText: 'What would you like to explore next?',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submitTopic(),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _incrementTap,
                child: const Text('Tap me to see UI updates'),
              ),
              const SizedBox(height: 8),
              Text('Button tapped $_tapCount time${_tapCount == 1 ? '' : 's'}'),
              if (_topic.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  'Great choice! Let\'s explore "$_topic" together.',
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
