import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:opinions/features/home%20screen/view_model/notifier/navigation_visibility_notifier.dart";

final navigationVisibilityProvider =
    NotifierProvider<NavigationVisibilityNotifier, bool>(
      NavigationVisibilityNotifier.new,
    );
