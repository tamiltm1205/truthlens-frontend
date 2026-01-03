
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String username = ModalRoute.of(context)?.settings.arguments as String? ?? 'User';
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF00FF41).withValues(alpha: 0.2),
                border: Border.all(color: Color(0xFF00FF41), width: 1),
              ),
              child: const Icon(
                Icons.visibility_rounded,
                size: 24,
                color: Color(0xFF00FF41),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'TruthLens',
                  style: GoogleFonts.outfit(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Security Scanner',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Color(0xFF00FF41),
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Row(
              children: [
                Text(
                  'Welcome, ${username.substring(0, 1).toUpperCase()}${username.substring(1)}',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(width: 12),
                IconButton(
                  icon: const Icon(Icons.logout, color: Color(0xFF00FF41)),
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/login');
                  },
                ),
              ],
            ),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.black,
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'What would you like to analyze?',
                style: Theme.of(context).textTheme.displayMedium,
              ),
              const SizedBox(height: 30),
              
              Expanded(
                child: GridView.count(
                  crossAxisCount: 1,
                  mainAxisSpacing: 40,
                  crossAxisSpacing: 20,
                  childAspectRatio: 1.8,
                  children: [
                    _DashboardCard(
                      title: 'Fake Photo Detector',
                      description: 'Upload images from social media to detect manipulation.',
                      icon: Icons.image_search,
                      color: Color.fromARGB(255, 215, 189, 21),
                      onTap: () => Navigator.pushNamed(context, '/upload'),
                    ),
                    _DashboardCard(
                      title: 'Link Inspector',
                      description: 'Analyze suspicious links and messages for spam/phishing.',
                      icon: Icons.security,
                      color: Color.fromARGB(255, 168, 23, 117),
                      onTap: () => Navigator.pushNamed(context, '/link-input'),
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

class _DashboardCard extends StatefulWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _DashboardCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  State<_DashboardCard> createState() => _DashboardCardState();
}

class _DashboardCardState extends State<_DashboardCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(
            color: _isHovered ? Color(0xFF00FF41).withValues(alpha: 0.1) : Colors.black,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: _isHovered ? Colors.white : Color(0xFF00FF41), 
              width: 1
            ),
            boxShadow: [
              BoxShadow(
                color: (_isHovered ? Colors.white : Color(0xFF00FF41)).withValues(alpha: 0.3),
                blurRadius: 15,
                spreadRadius: 1,
              ),
            ],
          ),
          padding: const EdgeInsets.all(24),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: widget.color.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                  border: Border.all(color: widget.color, width: 1),
                ),
                child: Icon(widget.icon, size: 40, color: widget.color),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.title,
                      style: GoogleFonts.outfit(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: _isHovered ? Color(0xFF00FF41) : Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.description,
                      style: TextStyle(
                        fontSize: 14,
                        color: _isHovered ? Color(0xFF00FF41) : Colors.white60,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: Color(0xFF00FF41)),
            ],
          ),
        ),
      ),
    );
  }
}
