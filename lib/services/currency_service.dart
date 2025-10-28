// lib/services/currency_service.dart

// 1. Nanti kamu perlu impor ini saat pakai API asli
// import 'package:http/http.dart' as http;
// import 'dart:convert';

class CurrencyService {

  // Ini adalah data dummy (palsu) untuk kurs mata uang
  final Map<String, double> _dummyRates = {
    'USD': 0.000061, // 1 IDR = 0.000061 USD (atau 1 USD = ~16,300 IDR)
    'EUR': 0.000057, // 1 IDR = 0.000057 EUR (atau 1 EUR = ~17,500 IDR)
    'JPY': 0.0096,   // 1 IDR = 0.0096 JPY (atau 1 JPY = ~104 IDR)
  };

  /// Fungsi untuk mengonversi total pengeluaran
  /// [amountInIdr] adalah jumlah dalam Rupiah
  /// [toCurrency] adalah mata uang tujuan (misal: "USD")
  Future<double> convert(double amountInIdr, String toCurrency) async {
    // ---- SIMULASI DELAY JARINGAN/API ----
    await Future.delayed(const Duration(milliseconds: 700));

    // ==============================================================
    // ==== ⬇️ IMPLEMENTASI API FRANKFURTER.APP DIMULAI DI SINI ⬇️ ====
    // ==============================================================

    /*
    try {
      final url = Uri.parse(
          'https://api.frankfurter.app/latest?amount=$amountInIdr&from=IDR&to=$toCurrency');
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final convertedValue = data['rates'][toCurrency];
        return convertedValue.toDouble();
      } else {
        throw Exception('Gagal mengambil data kurs');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
    */

    // ==============================================================
    // ==== ⬆️ IMPLEMENTASI API FRANKFURTER.APP BERAKHIR DI SINI ⬆️ ====
    // ==============================================================


    // ---- LOGIKA DUMMY (HAPUS INI JIKA SUDAH PAKAI API) ----
    if (_dummyRates.containsKey(toCurrency)) {
      double rate = _dummyRates[toCurrency]!;
      return amountInIdr * rate;
    } else {
      throw Exception('Mata uang dummy tidak ditemukan');
    }
    // ---- AKHIR LOGIKA DUMMY ----
  }
}
