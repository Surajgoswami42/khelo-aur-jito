import 'package:get/get.dart';
import 'token_model.dart'; // अपनी मॉडल फाइल का नाम यहाँ दें

class TokenController extends GetxController {
  var tokens = <TokenModel>[
    TokenModel(id: 1, color: 'Red', position: 0, isHome: true),
    TokenModel(id: 2, color: 'Red', position: 0, isHome: true),
    TokenModel(id: 3, color: 'Green', position: 0, isHome: true),
    TokenModel(id: 4, color: 'Blue', position: 0, isHome: true),
  ].obs;

  void moveToken(int tokenId, int diceValue) {
    int index = tokens.indexWhere((t) => t.id == tokenId);
    if (index != -1) {
      var token = tokens[index];
      token.isHome = false;
      token.position = (token.position + diceValue) % 52;
      tokens[index] = token;
      tokens.refresh();
    }
  }
}
