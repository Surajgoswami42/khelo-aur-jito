import 'package:get/get.dart';
import 'token_model.dart';

class LudoRulesController extends GetxController {
  // गोटी काटने का नियम
  void checkCapture(TokenModel movingToken, List<TokenModel> allTokens) {
    for (var token in allTokens) {
      if (token.color != movingToken.color &&
          token.position == movingToken.position &&
          token.position != 0 &&
          token.position != 13 &&
          token.position != 26 &&
          token.position != 39) {
        // गोटी कट गई, वापस घर भेजो
        token.position = 0;
        token.isHome = true;
      }
    }
  }

  // जीतने की शर्त की जाँच
  bool checkWin(List<TokenModel> playerTokens) {
    return playerTokens.every((token) => token.position == 57);
  }
}
