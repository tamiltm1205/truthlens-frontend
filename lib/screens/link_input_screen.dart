
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class LinkInputScreen extends StatefulWidget {
  const LinkInputScreen({super.key});

  @override
  State<LinkInputScreen> createState() => _LinkInputScreenState();
}

class _LinkInputScreenState extends State<LinkInputScreen> {
  final _controller = TextEditingController();
  bool _isAnalyzing = false;
  String? _result;
  Color _resultColor = Colors.green;
  

  void _analyzeLink() async {
    final text = _controller.text;
    if (text.isEmpty) return;

    setState(() {
      _isAnalyzing = true;
      _result = null;
    });

    await Future.delayed(const Duration(seconds: 2));

    bool isSafe = !text.toLowerCase().contains('hacker') && !text.toLowerCase().contains('spam');
    
    // Simple mock logic for demo
    if (text.contains('http') && (text.contains('xyz') || text.contains('free'))) {
      isSafe = false;
    }

    setState(() {
      _isAnalyzing = false;
      _result = isSafe ? 'No threats detected. This link appears safe.' : 'WARNING: Potential Phishing/Spam detected!';
      _resultColor = isSafe ? Colors.greenAccent : Colors.redAccent;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Link Inspector', style: GoogleFonts.outfit()),
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.black,
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Paste suspicious links or messages below.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 30),
            TextField(
              controller: _controller,
              maxLines: 5,
              style: TextStyle(color: Colors.white),
              
              
              decoration: const InputDecoration(
                hintText: 'e.g., "Congratulations! You won a prize..." or "http://suspicious-site.xyz"',
                alignLabelWithHint: true,
                prefixIcon: Padding(
                  padding: EdgeInsets.only(bottom: 80),
                  child: Icon(Icons.message_outlined),
                ),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: _isAnalyzing ? null : _analyzeLink,
              icon: _isAnalyzing ? Container() : const Icon(Icons.search),
              label: _isAnalyzing 
                  ? const Text('Scanning dear...') 
                  : const Text('Scan for Threats'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 20),
              ),
            ),
            const SizedBox(height: 40),
            if (_result != null)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: _resultColor.withValues(alpha: 0.1),
                  border: Border.all(color: _resultColor),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(
                      _resultColor == Colors.redAccent ? Icons.warning_amber_rounded : Icons.check_circle_outline,
                      color: _resultColor,
                      size: 30,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        _result!,
                        style: GoogleFonts.inter(
                          color: _resultColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
      ),
    );
  }
}
