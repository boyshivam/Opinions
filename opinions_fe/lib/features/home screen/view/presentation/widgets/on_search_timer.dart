import 'dart:async';

Timer? debounce;

class OnSearchTimer {

  // Future<void> Function(String) searchRequestFunction;
  // String query;

  void onSearchChanged(String query, searchRequestFunction) {
    debounce?.cancel();

    debounce = Timer(const Duration(milliseconds: 500), () {
      searchRequestFunction(query);
    });
  }
}
