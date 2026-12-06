import 'dart:async';

Timer? debounce;

class TextInputTimerHelper {
  //
  void onTextFieldInputTimer(String query) {
    debounce?.cancel();

    debounce = Timer(const Duration(milliseconds: 500), () {
      
    });
  }
}
