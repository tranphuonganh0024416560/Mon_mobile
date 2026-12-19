import 'package:flutter/foundation.dart';

/// Lớp điều khiển trạng thái bán kính hình tròn (tách riêng khỏi tầng UI).
class ContainerDimensionController extends ChangeNotifier {
  static const double minRadius = 10.0;
  static const double maxRadius = 200.0;

  double _radius = 50.0;
  String? _errorText;

  double get radius => _radius;
  double get diameter => _radius * 2;
  String? get errorText => _errorText;
  bool get hasError => _errorText != null;

  /// Cập nhật bán kính sau khi lọc/kiểm tra điều kiện 10..200 pixel.
  void updateRadius(String rawInput) {
    final normalized = rawInput.trim();

    if (normalized.isEmpty) {
      _errorText = 'Vui lòng nhập bán kính (từ 10 đến 200 pixel).';
      notifyListeners();
      return;
    }

    final parsed = double.tryParse(normalized);
    if (parsed == null) {
      _errorText = 'Giá trị không hợp lệ. Chỉ chấp nhận chữ số 0 - 9.';
      notifyListeners();
      return;
    }

    if (parsed < minRadius || parsed > maxRadius) {
      _errorText =
      'Bán kính phải nằm trong khoảng từ ${minRadius.toInt()} đến ${maxRadius.toInt()} pixel.';
      notifyListeners();
      return;
    }

    _errorText = null;
    _radius = parsed;
    notifyListeners();
  }

  /// Xóa thông báo lỗi khi người dùng chỉnh lại ô nhập (nếu cần).
  void clearError() {
    if (_errorText != null) {
      _errorText = null;
      notifyListeners();
    }
  }
}