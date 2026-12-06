import '../models/category_icon.dart';

import 'package:flutter/material.dart';

import '../../../core/enum/category_icon_section.dart';

import 'package:phosphor_flutter/phosphor_flutter.dart';

class CategoriesIcons {
  const CategoriesIcons._();

  static const Map<CategoryIconSection, List<CategoryIcon>> sections = {
    CategoryIconSection.home: [
      CategoryIcon('house', PhosphorIconsRegular.house),
      CategoryIcon('broom', PhosphorIconsRegular.broom),
      CategoryIcon('plant', PhosphorIconsRegular.plant),
      CategoryIcon('hammer', PhosphorIconsRegular.hammer),
      CategoryIcon('armchair', PhosphorIconsRegular.armchair),
      CategoryIcon('lightbulb', PhosphorIconsRegular.lightbulb),
      CategoryIcon('cooking_pot', PhosphorIconsRegular.cookingPot),
      CategoryIcon('washing_machine', PhosphorIconsRegular.washingMachine),
    ],
    CategoryIconSection.income: [
      CategoryIcon('money', PhosphorIconsRegular.money),
      CategoryIcon('wallet', PhosphorIconsRegular.wallet),
      CategoryIcon('file_text', PhosphorIconsRegular.fileText),
      CategoryIcon('briefcase', PhosphorIconsRegular.briefcase),
      CategoryIcon('piggy_bank', PhosphorIconsRegular.piggyBank),
      CategoryIcon('hand_heart', PhosphorIconsRegular.handHeart),
      CategoryIcon('chart_line_up', PhosphorIconsRegular.chartLineUp),
      CategoryIcon('arrows_left_right', PhosphorIconsRegular.arrowsLeftRight),
    ],
    CategoryIconSection.shopping: [
      CategoryIcon('tag', PhosphorIconsRegular.tag),
      CategoryIcon('gift', PhosphorIconsRegular.gift),
      CategoryIcon('ticket', PhosphorIconsRegular.ticket),
      CategoryIcon('t_shirt', PhosphorIconsRegular.tShirt),
      CategoryIcon('buildings', PhosphorIconsRegular.buildings),
      CategoryIcon('storefront', PhosphorIconsRegular.storefront),
      CategoryIcon('shopping_bag', PhosphorIconsRegular.shoppingBag),
      CategoryIcon('shopping_cart', PhosphorIconsRegular.shoppingCart),
    ],
    CategoryIconSection.foodDrink: [
      CategoryIcon('pizza', PhosphorIconsRegular.pizza),
      CategoryIcon('bread', PhosphorIconsRegular.bread),
      CategoryIcon('coffee', PhosphorIconsRegular.coffee),
      CategoryIcon('basket', PhosphorIconsRegular.basket),
      CategoryIcon('martini', PhosphorIconsRegular.martini),
      CategoryIcon('ice_cream', PhosphorIconsRegular.iceCream),
      CategoryIcon('fork_knife', PhosphorIconsRegular.forkKnife),
      CategoryIcon('hamburger', PhosphorIconsRegular.hamburger),
    ],
    CategoryIconSection.transport: [
      CategoryIcon('bus', PhosphorIconsRegular.bus),
      CategoryIcon('car', PhosphorIconsRegular.car),
      CategoryIcon('taxi', PhosphorIconsRegular.taxi),
      CategoryIcon('train', PhosphorIconsRegular.train),
      CategoryIcon('bicycle', PhosphorIconsRegular.bicycle),
      CategoryIcon('gas_pump', PhosphorIconsRegular.gasPump),
      CategoryIcon('airplane', PhosphorIconsRegular.airplane),
      CategoryIcon('motorcycle', PhosphorIconsRegular.motorcycle),
    ],
    CategoryIconSection.billsServices: [
      CategoryIcon('drop', PhosphorIconsRegular.drop),
      CategoryIcon('wifi', PhosphorIconsRegular.wifiHigh),
      CategoryIcon('wrench', PhosphorIconsRegular.wrench),
      CategoryIcon('receipt', PhosphorIconsRegular.receipt),
      CategoryIcon('lightning', PhosphorIconsRegular.lightning),
      CategoryIcon('mobile', PhosphorIconsRegular.deviceMobile),
      CategoryIcon('credit_card', PhosphorIconsRegular.creditCard),
      CategoryIcon('subscription', PhosphorIconsRegular.arrowsClockwise),
    ],
    CategoryIconSection.healthFitness: [
      CategoryIcon('pill', PhosphorIconsRegular.pill),
      CategoryIcon('heart', PhosphorIconsRegular.heart),
      CategoryIcon('tooth', PhosphorIconsRegular.tooth),
      CategoryIcon('barbell', PhosphorIconsRegular.barbell),
      CategoryIcon('hospital', PhosphorIconsRegular.hospital),
      CategoryIcon('lotus', PhosphorIconsRegular.flowerLotus),
      CategoryIcon('stethoscope', PhosphorIconsRegular.stethoscope),
      CategoryIcon('tai_chi', PhosphorIconsRegular.personSimpleTaiChi),
    ],
    CategoryIconSection.entertainmentLearning: [
      CategoryIcon('camera', PhosphorIconsRegular.camera),
      CategoryIcon('confetti', PhosphorIconsRegular.confetti),
      CategoryIcon('book_open', PhosphorIconsRegular.bookOpen),
      CategoryIcon('film_strip', PhosphorIconsRegular.filmStrip),
      CategoryIcon('music_note', PhosphorIconsRegular.musicNote),
      CategoryIcon('soccer_ball', PhosphorIconsRegular.soccerBall),
      CategoryIcon('graduation_cap', PhosphorIconsRegular.graduationCap),
      CategoryIcon('game_controller', PhosphorIconsRegular.gameController),
    ],
  };

  static final Map<String, IconData> _byKey = {
    for (final list in sections.values)
      for (final i in list) i.key: i.icon,
  };

  static final Map<IconData, String> _byIcon = {
    for (final list in sections.values)
      for (final i in list) i.icon: i.key,
  };

  static List<String> get keys => _byKey.keys.toList();

  static String? getKey(IconData icon) => _byIcon[icon];

  static IconData fromKey(String key) =>
      _byKey[key] ?? PhosphorIconsRegular.question;
}
