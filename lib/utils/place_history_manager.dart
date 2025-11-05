import 'package:avees/data/repository/response_models/autocomplete_place_model.dart';
import 'package:get_storage/get_storage.dart';

import 'shared_preference_utils.dart';

class PlaceHistoryManager {
  final GetStorage _storage = GetStorage(keyStorageName);

  // Fetch the current history (returns a list of HistoryItem objects)
  List<PlacePrediction> getHistory() {
    List<dynamic>? storedHistory =
        _storage.read<List<dynamic>>(keyPlaceHistory);
    List<PlacePrediction> history = [];

    if (storedHistory != null) {
      // Deserialize the list of Maps back into HistoryItem objects
      for (var item in storedHistory) {
        if (item is Map<String, dynamic>) {
          try {
            history.add(PlacePrediction.fromJson(item));
          } catch (_) {}
        }
      }
    }
    return history;
  }

  // Add a new item to the history (as HistoryItem)
  void addToHistory(PlacePrediction newItem) {
    List<PlacePrediction> history = getHistory();

    // Check if the item already exists (by `id`, for example), then remove it if necessary
    history.removeWhere((item) => item.id == newItem.id);

    // Add the new item at the top of the list
    history.insert(0, newItem);

    // Ensure the history list does not exceed 5 items
    if (history.length > 5) {
      history = history.sublist(0, 5);
    }

    // Serialize the list of HistoryItem objects to a list of Maps
    List<Map<String, dynamic>> serializedHistory =
        history.map((item) => item.toJson()).toList();

    // Save to GetStorage
    _storage.write(keyPlaceHistory, serializedHistory);
  }

  // Clear the history
  void clearHistory() {
    _storage.remove(keyPlaceHistory);
  }
}
