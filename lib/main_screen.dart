import 'package:flutter/material.dart';
import 'package:month6/history_screen.dart';
import 'package:month6/quiz_screen.dart';
import 'package:month6/repository.dart';
import 'package:month6/injection.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double _amount = 10;
  String? _category = 'All';
  String? _difficulty = 'All';
  Map<String, String> _categories = {'All': ''};
  bool _isLoadingCategories = true;

  final List<String> _difficulties = ['All', 'Easy', 'Medium', 'Hard'];

  @override
  void initState() {
    super.initState();
    _fetchCategories();
  }

  Future<void> _fetchCategories() async {
    final repository = getIt<Repository>();
    final categories = await repository.getCategories();
    if (mounted) {
      setState(() {
        _categories = categories;
        _isLoadingCategories = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Quiz',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const HistoryScreen()),
                      );
                    },
                    icon: const Icon(Icons.history, color: Colors.black, size: 28),
                  ),
                ],
              ),
              const Spacer(),
              Center(
                child: Image.network(
                  'https://ouch-cdn2.icons8.com/5lVpQhO3b_W5W_jY8Z9X6X6X6X6X6X6X6X6X6X6X6X/rs:fit:256:256/czM6Ly9pY29uczgu/b3VjaC1wcm9kLmFz/c2V0cy9zdmcvMjA5/LzE0NzY4OTVhLTlk/ZjgtNDY3Ny04YjA1/LWU4YjY1NjZlYmY1/OC5zdmc.png',
                  height: 180,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.psychology_outlined, size: 100, color: Color(0xFFD1C4E9)),
                ),
              ),
              const Spacer(),
              Text(
                "Questions amount: ${_amount.toInt()}",
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 8),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: const Color(0xFF6C63FF),
                  inactiveTrackColor: Colors.grey.shade200,
                  thumbColor: const Color(0xFF6C63FF),
                  overlayColor: const Color(0xFF6C63FF).withOpacity(0.1),
                  trackHeight: 4,
                ),
                child: Slider(
                  value: _amount,
                  min: 5,
                  max: 50,
                  divisions: 45,
                  onChanged: (v) => setState(() => _amount = v),
                ),
              ),
              const SizedBox(height: 20),
              _buildDropdown(
                "Category",
                _category,
                _categories.keys.toList(),
                (val) => setState(() => _category = val),
                isLoading: _isLoadingCategories,
              ),
              const SizedBox(height: 20),
              _buildDropdown(
                "Difficulty",
                _difficulty,
                _difficulties,
                (val) => setState(() => _difficulty = val),
              ),
              const Spacer(flex: 2),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => QuizScreen(
                          amount: _amount.toInt(),
                          category: _categories[_category] != '' ? _categories[_category] : null,
                          difficulty: _difficulty == 'All' ? null : _difficulty?.toLowerCase(),
                          categoryName: _category,
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    "START",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(String label, String? value, List<String> items, Function(String?) onChanged, {bool isLoading = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
        isLoading 
          ? const LinearProgressIndicator(color: Color(0xFF6C63FF), minHeight: 2)
          : DropdownButtonFormField<String>(
              value: items.contains(value) ? value : items.first,
              icon: const Icon(Icons.arrow_drop_down),
              isExpanded: true,
              decoration: InputDecoration(
                enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey.shade300)),
                focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF6C63FF))),
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
              ),
              items: items.map((e) => DropdownMenuItem(value: e, child: Text(e, overflow: TextOverflow.ellipsis))).toList(),
              onChanged: onChanged,
            ),
      ],
    );
  }
}
