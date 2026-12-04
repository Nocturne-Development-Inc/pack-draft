import '/components/botto_nav_bar/botto_nav_bar_widget.dart';
import '/components/market_stat_chip/market_stat_chip_widget.dart';
import '/components/marketplace_buy_card/marketplace_buy_card_widget.dart';
import '/components/marketplace_card/marketplace_card_widget.dart';
import '/components/text_field/text_field_widget.dart';
import '/components/trade_row/trade_row_widget.dart';
import '/flutter_flow/flutter_flow_charts.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'marketplace_widget.dart' show MarketplaceWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MarketplaceModel extends FlutterFlowModel<MarketplaceWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for MarketStatChip.
  late MarketStatChipModel marketStatChipModel1;
  // Model for MarketStatChip.
  late MarketStatChipModel marketStatChipModel2;
  // Model for MarketplaceBuyCard component.
  late MarketplaceBuyCardModel marketplaceBuyCardModel1;
  // Model for MarketplaceBuyCard component.
  late MarketplaceBuyCardModel marketplaceBuyCardModel2;
  // Model for MarketplaceCard.
  late MarketplaceCardModel marketplaceCardModel1;
  // Model for MarketplaceCard.
  late MarketplaceCardModel marketplaceCardModel2;
  // Model for TradeRow.
  late TradeRowModel tradeRowModel1;
  // Model for TradeRow.
  late TradeRowModel tradeRowModel2;
  // Model for TextField.
  late TextFieldModel textFieldModel;
  // Model for BottoNavBar component.
  late BottoNavBarModel bottoNavBarModel;

  @override
  void initState(BuildContext context) {
    marketStatChipModel1 = createModel(context, () => MarketStatChipModel());
    marketStatChipModel2 = createModel(context, () => MarketStatChipModel());
    marketplaceBuyCardModel1 =
        createModel(context, () => MarketplaceBuyCardModel());
    marketplaceBuyCardModel2 =
        createModel(context, () => MarketplaceBuyCardModel());
    marketplaceCardModel1 = createModel(context, () => MarketplaceCardModel());
    marketplaceCardModel2 = createModel(context, () => MarketplaceCardModel());
    tradeRowModel1 = createModel(context, () => TradeRowModel());
    tradeRowModel2 = createModel(context, () => TradeRowModel());
    textFieldModel = createModel(context, () => TextFieldModel());
    bottoNavBarModel = createModel(context, () => BottoNavBarModel());
  }

  @override
  void dispose() {
    marketStatChipModel1.dispose();
    marketStatChipModel2.dispose();
    marketplaceBuyCardModel1.dispose();
    marketplaceBuyCardModel2.dispose();
    marketplaceCardModel1.dispose();
    marketplaceCardModel2.dispose();
    tradeRowModel1.dispose();
    tradeRowModel2.dispose();
    textFieldModel.dispose();
    bottoNavBarModel.dispose();
  }
}
