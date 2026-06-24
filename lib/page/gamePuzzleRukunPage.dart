import 'package:flutter/material.dart';

// Model data untuk item rukun shalat
class RukunItem {
  final int id;
  final String name;
  final IconData icon;
  final Color color;

  RukunItem({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });
}

class GamePuzzleRukunPage extends StatefulWidget {
  const GamePuzzleRukunPage({super.key});

  @override
  State<GamePuzzleRukunPage> createState() => _GamePuzzleRukunPageState();
}

class _GamePuzzleRukunPageState extends State<GamePuzzleRukunPage> {
  // 1. Data urutan rukun yang benar (Target)
  final List<RukunItem> _correctOrder = [
    RukunItem(
      id: 1,
      name: '1. Niat',
      icon: Icons.accessibility_new,
      color: Colors.orange,
    ),
    RukunItem(
      id: 2,
      name: '2. Takbiratul Ihram',
      icon: Icons.pan_tool_rounded,
      color: Colors.blue,
    ),
    RukunItem(
      id: 3,
      name: '3. Membaca Al-Fatihah',
      icon: Icons.menu_book_rounded,
      color: Colors.green,
    ),
    RukunItem(
      id: 4,
      name: '4. Ruku\'',
      icon: Icons.airline_seat_recline_extra_rounded,
      color: Colors.purple,
    ),
  ];

  // 2. Data pilihan yang diacak untuk di-drag oleh anak-anak
  late List<RukunItem> _shuffledOptions;

  // 3. Menyimpan status jawaban di setiap kotak target (null berarti belum diisi)
  late Map<int, RukunItem?> _slots;

  @override
  void initState() {
    super.initState();
    _resetGame();
  }

  void _resetGame() {
    setState(() {
      // Mengacak urutan pilihan
      _shuffledOptions = List.from(_correctOrder)..shuffle();
      // Mengosongkan kembali semua slot target
      _slots = {for (var item in _correctOrder) item.id: null};
    });
  }

  @override
  Widget build(BuildContext context) {
    // Mengecek apakah semua puzzle sudah terisi dengan benar
    bool isGameOver = _slots.values.every((element) => element != null);

    return Scaffold(
      // Menggunakan Stack agar bisa menaruh background gambar islami Anda di bawah komponen game
      body: Stack(
        children: [
          // BACKGROUND: Sementara menggunakan warna/gradasi (bisa diganti Image.asset Anda)
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFE0F7FA), Color(0xFFFFF9C4)],
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  // const SizedBox(height: 20),
                  // --- HEADER ---
                  const Text(
                    'Urutkan Rukun Shalat',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2C3E50),
                    ),
                  ),
                  const Text(
                    'Geser kotak bawah ke urutan yang tepat!',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.blueGrey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // --- AREA TARGET (KOTAK KOSONG YANG HARUS DIISI) ---
                  Expanded(
                    flex: 3,
                    child: ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _correctOrder.length,
                      separatorBuilder:
                          (context, index) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final targetItem = _correctOrder[index];
                        final currentPlacedItem = _slots[targetItem.id];

                        return DragTarget<RukunItem>(
                          // Logika ketika item di-drop ke target ini
                          onAcceptWithDetails: (details) {
                            if (details.data.id == targetItem.id) {
                              setState(() {
                                _slots[targetItem.id] = details.data;
                                _shuffledOptions.removeWhere(
                                  (item) => item.id == details.data.id,
                                );
                              });
                              // Efek suara atau feedback sukses bisa ditaruh di sini
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Ups! Urutannya belum tepat, coba lagi ya!',
                                  ),
                                  duration: Duration(milliseconds: 600),
                                  backgroundColor: Colors.redAccent,
                                ),
                              );
                            }
                          },
                          builder: (context, candidateData, rejectedData) {
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              height: 70,
                              decoration: BoxDecoration(
                                color:
                                    currentPlacedItem != null
                                        ? currentPlacedItem.color.withOpacity(
                                          0.2,
                                        )
                                        : Colors.white.withOpacity(0.7),
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color:
                                      currentPlacedItem != null
                                          ? targetItem.color
                                          : Colors.grey.shade400,
                                  width: currentPlacedItem != null ? 3 : 2,
                                ),
                              ),
                              child: Row(
                                children: [
                                  const SizedBox(width: 20),
                                  // Angka Urutan (Indikator)
                                  CircleAvatar(
                                    backgroundColor: targetItem.color,
                                    radius: 16,
                                    child: Text(
                                      '${index + 1}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 20),
                                  // Teks/Gambar yang berhasil ditaruh
                                  Text(
                                    currentPlacedItem != null
                                        ? currentPlacedItem.name
                                        : 'Tarik ke sini...',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color:
                                          currentPlacedItem != null
                                              ? Colors.black87
                                              : Colors.grey,
                                    ),
                                  ),
                                  const Spacer(),
                                  if (currentPlacedItem != null)
                                    Icon(
                                      Icons.check_circle,
                                      color: targetItem.color,
                                      size: 28,
                                    ),
                                  const SizedBox(width: 20),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),

                  // --- AREA PILIHAN YANG BISA DI-DRAG ---
                  const Divider(thickness: 2),
                  const SizedBox(height: 10),
                  Expanded(
                    flex: 2,
                    child:
                        isGameOver
                            ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.stars_rounded,
                                  color: Colors.amber,
                                  size: 80,
                                ),
                                const Text(
                                  'Hore! Kamu Hebat! 🎉',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 15),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 30,
                                      vertical: 12,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  onPressed: _resetGame,
                                  child: const Text(
                                    'Main Lagi',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            )
                            : Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              alignment: WrapAlignment.center,
                              children:
                                  _shuffledOptions.map((item) {
                                    return Draggable<RukunItem>(
                                      data: item,
                                      // Tampilan saat item ditarik oleh jari
                                      feedback: Material(
                                        color: Colors.transparent,
                                        child: _buildPuzzleCard(
                                          item,
                                          isFeedback: true,
                                        ),
                                      ),
                                      // Tampilan asli yang tertinggal di bawah saat ditarik (opsional dibuat transparan)
                                      childWhenDragging: Opacity(
                                        opacity: 0.3,
                                        child: _buildPuzzleCard(item),
                                      ),
                                      child: _buildPuzzleCard(item),
                                    );
                                  }).toList(),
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

  // Helper widget untuk kartu pilihan puzzle
  Widget _buildPuzzleCard(RukunItem item, {bool isFeedback = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: item.color,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: isFeedback ? 8 : 4,
            offset: isFeedback ? const Offset(4, 4) : const Offset(2, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(item.icon, color: Colors.white),
          const SizedBox(width: 8),
          Text(
            item.name
                .split('. ')
                .last, // Menghilangkan angka urut di tombol pilihan
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
