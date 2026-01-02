import 'package:flutter/material.dart';
import '../models/body_part.dart';
import '../widgets/body_diagram.dart';
import 'result_screen.dart';

class InputBurnAreaScreen extends StatefulWidget {
  final bool isAdult;

  const InputBurnAreaScreen({
    super.key,
    required this.isAdult,
  });

  @override
  State<InputBurnAreaScreen> createState() => _InputBurnAreaScreenState();
}

class _InputBurnAreaScreenState extends State<InputBurnAreaScreen> 
    with SingleTickerProviderStateMixin {
  late List<BodyPart> bodyParts;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    bodyParts = LundBrowderData.getBodyParts();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  double get totalPercentage {
    return bodyParts
        .where((part) => part.isSelected)
        .fold(0.0, (sum, part) => sum + part.getPercentage(widget.isAdult));
  }

  List<String> get selectedPartNames {
    return bodyParts
        .where((part) => part.isSelected)
        .map((part) => part.name)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Input Area Luka'),
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(
              icon: Icon(Icons.person),
              text: 'Tampak Depan',
            ),
            Tab(
              icon: Icon(Icons.person_outline),
              text: 'Tampak Belakang',
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Info kategori usia
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            color: widget.isAdult 
                ? Colors.green.shade100 
                : Colors.orange.shade100,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  widget.isAdult ? Icons.person : Icons.child_care,
                  size: 20,
                  color: widget.isAdult 
                      ? Colors.green.shade700 
                      : Colors.orange.shade700,
                ),
                const SizedBox(width: 8),
                Text(
                  'Kategori: ${widget.isAdult ? "Dewasa" : "Anak"}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: widget.isAdult 
                        ? Colors.green.shade700 
                        : Colors.orange.shade700,
                  ),
                ),
              ],
            ),
          ),
          
          // Tab View dengan diagram
          Expanded(
            flex: 2,
            child: TabBarView(
              controller: _tabController,
              children: [
                // Tampak Depan
                BodyDiagram(
                  isFront: true,
                  bodyParts: bodyParts,
                  isAdult: widget.isAdult,
                ),
                // Tampak Belakang
                BodyDiagram(
                  isFront: false,
                  bodyParts: bodyParts,
                  isAdult: widget.isAdult,
                ),
              ],
            ),
          ),
          
          // Checklist bagian tubuh
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withAlpha(51),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  const Text(
                    'Pilih Area yang Terkena Luka Bakar',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1976D2),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: bodyParts.length,
                      itemBuilder: (context, index) {
                        final part = bodyParts[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          elevation: part.isSelected ? 4 : 1,
                          color: part.isSelected 
                              ? Colors.red.shade50 
                              : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(
                              color: part.isSelected 
                                  ? Colors.red.shade300 
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: CheckboxListTile(
                            title: Text(
                              part.name,
                              style: TextStyle(
                                fontWeight: part.isSelected 
                                    ? FontWeight.bold 
                                    : FontWeight.normal,
                                color: part.isSelected 
                                    ? Colors.red.shade700 
                                    : Colors.black87,
                              ),
                            ),
                            subtitle: Text(
                              '${part.getPercentage(widget.isAdult).toStringAsFixed(0)}% TBSA',
                              style: TextStyle(
                                color: part.isSelected 
                                    ? Colors.red.shade600 
                                    : Colors.grey.shade600,
                              ),
                            ),
                            value: part.isSelected,
                            activeColor: Colors.red.shade600,
                            checkColor: Colors.white,
                            onChanged: (bool? value) {
                              setState(() {
                                part.isSelected = value ?? false;
                              });
                            },
                            secondary: Icon(
                              _getIconForPart(part.id),
                              color: part.isSelected 
                                  ? Colors.red.shade600 
                                  : Colors.grey.shade400,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Total dan tombol hitung
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withAlpha(51),
                  blurRadius: 8,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SafeArea(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total Sementara:',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        '${totalPercentage.toStringAsFixed(0)}% TBSA',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: totalPercentage > 0 
                              ? Colors.red.shade600 
                              : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: selectedPartNames.isNotEmpty
                          ? () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ResultScreen(
                                    isAdult: widget.isAdult,
                                    totalPercentage: totalPercentage,
                                    selectedParts: selectedPartNames,
                                  ),
                                ),
                              );
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2196F3),
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: Colors.grey.shade300,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.calculate),
                          SizedBox(width: 8),
                          Text(
                            'Lihat Hasil Perhitungan',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconForPart(String id) {
    switch (id) {
      case 'head_neck':
        return Icons.face;
      case 'right_arm':
      case 'left_arm':
        return Icons.back_hand;
      case 'front_torso':
      case 'back_torso':
        return Icons.accessibility_new;
      case 'right_leg':
      case 'left_leg':
        return Icons.airline_seat_legroom_normal;
      case 'genital':
        return Icons.circle;
      default:
        return Icons.circle;
    }
  }
}
