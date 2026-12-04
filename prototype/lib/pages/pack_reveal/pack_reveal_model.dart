import '/components/button/button_widget.dart';
import '/components/trading_card/trading_card_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'pack_reveal_widget.dart' show PackRevealWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PackRevealModel extends FlutterFlowModel<PackRevealWidget> {
  ///  Local state fields for this page.

  double revealOffset = 0.0;

  double pressStartY = 0.0;

  int currentCardIndex = 0;

  int currentCardNumber = 1;

  double revealOffsetX = 0.0;

  ///  State fields for stateful widgets in this page.

  // Model for TradingCard.
  late TradingCardModel tradingCardModel1;
  // Model for TradingCard.
  late TradingCardModel tradingCardModel2;
  // Model for TradingCard.
  late TradingCardModel tradingCardModel3;
  // Model for TradingCard.
  late TradingCardModel tradingCardModel4;
  // Model for TradingCard.
  late TradingCardModel tradingCardModel5;
  // Model for Button component.
  late ButtonModel buttonModel;

  @override
  void initState(BuildContext context) {
    tradingCardModel1 = createModel(context, () => TradingCardModel());
    tradingCardModel2 = createModel(context, () => TradingCardModel());
    tradingCardModel3 = createModel(context, () => TradingCardModel());
    tradingCardModel4 = createModel(context, () => TradingCardModel());
    tradingCardModel5 = createModel(context, () => TradingCardModel());
    buttonModel = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    tradingCardModel1.dispose();
    tradingCardModel2.dispose();
    tradingCardModel3.dispose();
    tradingCardModel4.dispose();
    tradingCardModel5.dispose();
    buttonModel.dispose();
  }
}
