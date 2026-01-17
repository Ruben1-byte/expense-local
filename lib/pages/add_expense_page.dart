import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../database/db_helper.dart';

class AddExpensePage extends StatefulWidget {
  const AddExpensePage({super.key});

  @override
  State<AddExpensePage> createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  final judulController = TextEditingController();
  final nominalController = TextEditingController();

  String jenis = 'Pengeluaran';

  @override
  void dispose() {
    judulController.dispose();
    nominalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Transaksi'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Jenis Transaksi',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // === PILIH JENIS ===
            Row(
              children: [
                Expanded(
                  child: _jenisButton(
                    title: 'Pemasukan',
                    icon: Icons.arrow_downward,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _jenisButton(
                    title: 'Pengeluaran',
                    icon: Icons.arrow_upward,
                    color: Colors.red,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              'Judul Transaksi',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _inputField(
              controller: judulController,
              hint: 'Contoh: Beli Makan',
              icon: Icons.title,
            ),

            const SizedBox(height: 20),

            const Text(
              'Nominal',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _inputField(
              controller: nominalController,
              hint: 'Contoh: 50000',
              icon: Icons.attach_money,
              isNumber: true,
            ),

            const SizedBox(height: 30),

            // === SIMPAN TRANSAKSI ===
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      jenis == 'Pemasukan' ? Colors.green : Colors.red,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () async {
                  if (judulController.text.isEmpty ||
                      nominalController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Semua field wajib diisi'),
                      ),
                    );
                    return;
                  }

                  final expense = Expense(
                    judul: judulController.text,
                    nominal: int.parse(nominalController.text),
                    jenis: jenis,
                    tanggal: DateTime.now().toIso8601String(),
                  );

                  await DBHelper.instance.insertExpense(expense);

                  // 🔥 PENTING: KIRIM SIGNAL KE HOME
                  Navigator.pop(context, true);
                },
                child: const Text(
                  'SIMPAN TRANSAKSI',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= WIDGET =================

  Widget _jenisButton({
    required String title,
    required IconData icon,
    required Color color,
  }) {
    final bool isSelected = jenis == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          jenis = title;
        });
      },
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: isSelected ? color : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? Colors.white : color),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.white : color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool isNumber = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType:
          isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
