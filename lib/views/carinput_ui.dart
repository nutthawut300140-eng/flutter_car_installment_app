import 'package:material_ui/material_ui.dart';

class CarinputUi extends StatefulWidget {
  const CarinputUi({super.key});

  @override
  State<CarinputUi> createState() => _CarinputUiState();
}

class _CarinputUiState extends State<CarinputUi> {
  // สีหลักโทนเดียวกับหน้า SplashScreen
  final Color _primaryColor = const Color.fromARGB(255, 23, 32, 23);

  // ตัวควบคุมช่องกรอกข้อมูล
  final TextEditingController _carPriceCtrl = TextEditingController();
  final TextEditingController _downPaymentCtrl = TextEditingController();
  final TextEditingController _interestCtrl = TextEditingController();

  // ตัวเลือกระยะเวลาผ่อน (เดือน) และค่าที่เลือกเริ่มต้น
  final List<int> _monthOptions = [24, 36, 48, 60, 72, 84];
  int _selectedMonth = 24;

  // เก็บผลค่างวดรถ (null = ยังไม่คำนวณ)
  double? _installmentResult;

  @override
  void dispose() {
    _carPriceCtrl.dispose();
    _downPaymentCtrl.dispose();
    _interestCtrl.dispose();
    super.dispose();
  }

  // แสดงข้อความแจ้งเตือนด้านล่าง (SnackBar)
  void _showWarning(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  // ฟังก์ชันตรวจสอบข้อมูลและคำนวณค่างวดรถ
  void _calculateInstallment() {
    // 1. ตรวจสอบว่ากรอกข้อมูลครบหรือยัง
    if (_carPriceCtrl.text.trim().isEmpty) {
      _showWarning('กรุณาป้อนราคารถ');
      return;
    }
    if (_downPaymentCtrl.text.trim().isEmpty) {
      _showWarning('กรุณาป้อนจำนวนเงินดาวน์');
      return;
    }
    if (_interestCtrl.text.trim().isEmpty) {
      _showWarning('กรุณาป้อนดอกเบี้ย');
      return;
    }

    // 2. แปลงข้อความเป็นตัวเลข (รองรับกรณีพิมพ์ลูกน้ำคั่นหลัก)
    final double? carPrice =
        double.tryParse(_carPriceCtrl.text.trim().replaceAll(',', ''));
    final double? downPaymentPercent =
        double.tryParse(_downPaymentCtrl.text.trim().replaceAll(',', ''));
    final double? interestRate =
        double.tryParse(_interestCtrl.text.trim().replaceAll(',', ''));

    if (carPrice == null || carPrice <= 0) {
      _showWarning('กรุณาป้อนราคารถให้ถูกต้อง');
      return;
    }
    if (downPaymentPercent == null ||
        downPaymentPercent < 0 ||
        downPaymentPercent >= 100) {
      _showWarning('กรุณาป้อนจำนวนเงินดาวน์ (%) ให้ถูกต้อง');
      return;
    }
    if (interestRate == null || interestRate < 0) {
      _showWarning('กรุณาป้อนดอกเบี้ยให้ถูกต้อง');
      return;
    }

    // 3. คำนวณตามสูตร
    final double downPayment = carPrice * downPaymentPercent / 100;
    final double loanAmount = carPrice - downPayment;
    final double totalInterest =
        loanAmount * (interestRate / 100) * (_selectedMonth / 12);
    final double monthlyInstallment =
        (loanAmount + totalInterest) / _selectedMonth;

    // 4. ปิดคีย์บอร์ดและอัปเดตผลลัพธ์บนหน้าจอ
    FocusScope.of(context).unfocus();
    setState(() {
      _installmentResult = monthlyInstallment;
    });
  }

  // ฟังก์ชันล้างข้อมูลทั้งหมดกลับเป็นค่าเริ่มต้น
  void _clearData() {
    FocusScope.of(context).unfocus();
    setState(() {
      _carPriceCtrl.clear();
      _downPaymentCtrl.clear();
      _interestCtrl.clear();
      _selectedMonth = 24;
      _installmentResult = null;
    });
  }

  // สร้างปุ่มเลือกระยะเวลาผ่อน 1 ปุ่ม
  Widget _buildMonthButton(int month) {
    final bool isSelected = _selectedMonth == month;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: ElevatedButton(
          onPressed: () {
            setState(() {
              _selectedMonth = month;
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor:
                isSelected ? _primaryColor : const Color(0xFFEEEEEE),
            foregroundColor: isSelected ? Colors.white : Colors.grey[700],
            elevation: isSelected ? 2 : 1,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text('$month'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7FA),

      // แถบหัวข้อด้านบน (AppBar)
      appBar: AppBar(
        backgroundColor: _primaryColor,
        centerTitle: true,
        title: const Text(
          'คำนวณงวดรถ',
          style: TextStyle(color: Colors.white),
        ),
      ),

      // เนื้อหาหลักแบบเลื่อนขึ้นลงได้
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // หัวข้อหน้า
            const Text(
              'คำนวณงวดรถ',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // รูปโลโก้
            Center(
              child: Image.asset(
                'assets/images/logo.png',
                width: 140,
                height: 140,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 24),

            // ช่องป้อนราคารถ
            const Text(
              'ราคารถ (บาท)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _carPriceCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: 'เช่น 1,299,990.00  879,000.00',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ช่องป้อนจำนวนเงินดาวน์ (%)
            const Text(
              'จำนวนเงินดาวน์ (%)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _downPaymentCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: 'เช่น 15, 20',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ส่วนเลือกระยะเวลาผ่อน (เดือน)
            const Text(
              'ระยะเวลาผ่อน (เดือน)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _buildMonthButton(_monthOptions[0]),
                _buildMonthButton(_monthOptions[1]),
                _buildMonthButton(_monthOptions[2]),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _buildMonthButton(_monthOptions[3]),
                _buildMonthButton(_monthOptions[4]),
                _buildMonthButton(_monthOptions[5]),
              ],
            ),
            const SizedBox(height: 16),

            // ช่องป้อนดอกเบี้ย (ร้อยละต่อปี)
            const Text(
              'ดอกเบี้ย (ร้อยละต่อปี)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _interestCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: 'เช่น 1.99, 2.89',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // ปุ่มคำนวณ
            ElevatedButton(
              onPressed: _calculateInstallment,
              style: ElevatedButton.styleFrom(
                backgroundColor: _primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'คำนวณ',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),

            // ปุ่มยกเลิก (ล้างข้อมูล)
            ElevatedButton(
              onPressed: _clearData,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF5722),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'ยกเลิก',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),

            // ส่วนแสดงผลค่างวดรถ (แสดงเมื่อกดคำนวณแล้วเท่านั้น)
            if (_installmentResult != null) ...[
              const SizedBox(height: 28),
              const Text(
                'ผลค่างวดรถ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 24),
                decoration: BoxDecoration(
                  color: _primaryColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const Text(
                      'ค่างวดรถ',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _installmentResult!.toStringAsFixed(2),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'บาท/เดือน',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ],
        ),
      ),
    );
  }
}
