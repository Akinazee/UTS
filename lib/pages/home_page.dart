// lib/pages/home_page.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transaction_model.dart';
import 'add_transaction_page.dart'; // Impor halaman tambah
import 'conversion_page.dart'; // Impor halaman konversi

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //DATABASE
  final List<TransactionModel> _transactions = [
    // Data dummy baru dengan tipe 'income' dan 'expense'
    TransactionModel(
      description: 'Gaji Bulanan',
      amount: 5000000,
      category: 'Gaji',
      date: DateTime.now().subtract(const Duration(days: 0)),
      type: 'income',
    ),
    TransactionModel(
      description: 'Nasi Padang',
      amount: 25000,
      category: 'Makanan',
      date: DateTime.now().subtract(const Duration(days: 1)),
      type: 'expense',
    ),
    TransactionModel(
      description: 'Bensin Motor',
      amount: 30000,
      category: 'Transportasi',
      date: DateTime.now().subtract(const Duration(days: 2)),
      type: 'expense',
    ),
    TransactionModel(
      description: 'Bayar Listrik',
      amount: 150000,
      category: 'Tagihan',
      date: DateTime.now().subtract(const Duration(days: 3)),
      type: 'expense',
    ),
  ];
  //AKHIR DATABASE

  // Variabel state baru untuk saldo
  double _totalIncome = 0;
  double _totalExpense = 0;
  double _mainBalance = 0;

  @override
  void initState() {
    super.initState();
    _calculateBalance(); // Ganti nama fungsi
  }

  // Logika baru untuk menghitung Saldo
  void _calculateBalance() {
    double totalIncome = 0;
    double totalExpense = 0;

    for (var tx in _transactions) {
      if (tx.type == 'income') {
        totalIncome += tx.amount;
      } else if (tx.type == 'expense') {
        totalExpense += tx.amount;
      }
    }

    setState(() {
      _totalIncome = totalIncome;
      _totalExpense = totalExpense;
      _mainBalance = totalIncome - totalExpense; // Saldo = Pemasukan - Pengeluaran
    });
  }

  // Fungsi untuk pindah ke halaman konversi
  void _goToConversionPage() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ConversionPage(
          // Kirim data SALDO UTAMA
          totalExpenseInIdr: _mainBalance,
        ),
      ),
    );
  }

  // Fungsi untuk navigasi ke Halaman Tambah Transaksi
  void _navigateToAddTransaction() async {
    // Tunggu hasil (data) yang dikirim kembali oleh AddTransactionPage
    final newTransaction = await Navigator.of(context).push<TransactionModel>(
      MaterialPageRoute(builder: (context) => const AddTransactionPage()),
    );

    // Jika user menekan tombol "Simpan" (dan newTransaction tidak null)
    if (newTransaction != null) {
      setState(() {
        // Tambahkan ke daftar
        _transactions.insert(0, newTransaction);
        // Hitung ulang saldo
        _calculateBalance();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final idrFormatter =
    NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // --- KARTU RINGKASAN (BISA DI-KLIK) ---
          _buildSummaryCard(idrFormatter),

          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Riwayat Transaksi',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          // --- DAFTAR TRANSAKSI ---
          Expanded(
            child: ListView.builder(
              itemCount: _transactions.length,
              itemBuilder: (context, index) {
                final tx = _transactions[index];
                // Cek apakah income atau expense
                final bool isIncome = tx.type == 'income';
                final Color amountColor = isIncome ? Colors.green : Colors.red;
                final String amountPrefix = isIncome ? '+' : '-';

                return Card(
                  // Menggunakan CardTheme dari main.dart
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: amountColor.withAlpha(25),
                      child: Icon(
                        _getIconForCategory(tx.category, isIncome),
                        color: amountColor,
                      ),
                    ),
                    title: Text(tx.description),
                    subtitle: Text(tx.category),
                    trailing: Text(
                      '$amountPrefix${idrFormatter.format(tx.amount)}',
                      style: TextStyle(
                        color: amountColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      // --- TOMBOL TAMBAH TRANSAKSI ---
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddTransaction,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }

  // Widget helper untuk kartu ringkasan (Layout BARU)
  Widget _buildSummaryCard(NumberFormat idrFormatter) {
    // Dibungkus InkWell agar bisa di-klik
    return InkWell(
      onTap: _goToConversionPage, // Panggil fungsi pindah halaman
      child: Card(
        // Menggunakan CardTheme dari main.dart
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Saldo Utama Anda', // Label baru
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              Text(
                idrFormatter.format(_mainBalance), // Data Saldo
                style:
                const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const Divider(height: 24.0),
              // Layout Row untuk Pemasukan dan Pengeluaran
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Kolom Pemasukan (Widget Column)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.arrow_upward,
                              color: Colors.green, size: 16),
                          SizedBox(width: 4),
                          Text('Pemasukan', style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                      Text(
                        idrFormatter.format(_totalIncome),
                        style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.w600,
                            fontSize: 16),
                      ),
                    ],
                  ),
                  // Kolom Pengeluaran (Widget Column)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Row(
                        children: [
                          Text('Pengeluaran',
                              style: TextStyle(color: Colors.grey)),
                          SizedBox(width: 4),
                          Icon(Icons.arrow_downward,
                              color: Colors.red, size: 16),
                        ],
                      ),
                      Text(
                        idrFormatter.format(_totalExpense),
                        style: const TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.w600,
                            fontSize: 16),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Link ke Konversi
              const Row(
                children: [
                  Text(
                    'Lihat Konversi Saldo', // Update teks
                    style: TextStyle(
                        color: Colors.deepPurple,
                        fontWeight: FontWeight.w500),
                  ),
                  Spacer(),
                  Icon(Icons.arrow_forward_ios,
                      size: 16, color: Colors.deepPurple),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  // Fungsi helper untuk ikon (dummy) - diupdate
  IconData _getIconForCategory(String category, bool isIncome) {
    if (isIncome) {
      // Ikon untuk Pemasukan
      switch (category) {
        case 'Gaji':
          return Icons.wallet;
        case 'Hadiah':
          return Icons.card_giftcard;
        default:
          return Icons.attach_money;
      }
    } else {
      // Ikon untuk Pengeluaran (logic lama)
      switch (category) {
        case 'Makanan':
          return Icons.fastfood;
        case 'Transportasi':
          return Icons.directions_bus;
        case 'Tagihan':
          return Icons.receipt;
        case 'Hiburan':
          return Icons.movie;
        default:
          return Icons.shopping_cart;
      }
    }
  }
}