class ApiConfig {
  // // Untuk Android Emulator
  // static const String baseUrl = 'http://10.0.2.2:8000/api';
  
  // Untuk iOS Simulator (uncomment kalau pakai iOS)
  // static const String baseUrl = 'http://127.0.0.1:8000/api';
  
  // Untuk HP fisik (ganti dengan IP komputer kamu)
  // Cek IP dengan: ipconfig (Windows) atau ifconfig (Mac/Linux)
  static const String baseUrl = 'http://192.168.100.17:8000/api';

  
  // Endpoints
  static const String login = '/login';
  static const String register = '/register';
  static const String logout = '/logout';
  static const String profile = '/profile';
  static const String products = '/products';
}