import 'package:material_ui/material_ui.dart';
import 'carinput_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  // หน่วงเวลา 3 วินาที แล้วเปลี่ยนไปหน้า CarinputUi อัตโนมัติ
  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => const CarinputUi(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 23, 32, 23),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            children: [
              // ส่วนเนื้อหาหลักตรงกลางหน้าจอ
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // โลโก้แอป
                      Image.asset(
                        'assets/images/logo.png',
                        width: 200,
                        height: 200,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 24),

                      // ชื่อแอปภาษาไทย
                      const Text(
                        'คำนวณงวดรถ',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // ชื่อแอปภาษาอังกฤษ
                      const Text(
                        'CAR INSTALLMENTS',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 28),

                      // ตัวแสดงสถานะกำลังโหลด
                      const SizedBox(
                        width: 38,
                        height: 38,
                        child: CircularProgressIndicator(
                          strokeWidth: 3.5,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ข้อความเครดิตด้านล่าง
              const Padding(
                padding: EdgeInsets.only(bottom: 16),
                child: Text(
                  'พัฒนาโดย\nS6952D10014 นาย ณัฐวุฒิ พิทักษ์จินดาพร',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF7F9EC2),
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
