import 'package:get/get.dart';

import 'english.dart';
import 'spanish.dart';

class Strings extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en': EnglishTranslation.translationMap,
        'es': SpanishTranslation.translationMap,
      };
}
