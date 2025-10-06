import 'package:get/get.dart';
import 'package:mobileflutter_1/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashscreenController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    checkLogin();

    // Simulasi proses loading selama 3 detik
    // Future.delayed(const Duration(seconds: 3), () {
    //   // Setelah loading selesai, navigasi ke halaman utama
    //   Get.offNamed('/home'); // Ganti '/home' dengan rute halaman utama Anda
    // });
  }

  checkLogin() async {
    await Future.delayed(
      const Duration(seconds: 5),
    ); // Simulasi loading selama 2 detik
    final prefs = await SharedPreferences.getInstance();
    final savedUsername = prefs.getString('username');

    if (savedUsername != null) {
      // Pengguna sudah login, navigasi ke halaman utama
      Get.offAllNamed(Routes.initial);
    } else {
      // Pengguna belum login, navigasi ke halaman login
      Get.offAllNamed(Routes.login);
    }
  }
}
