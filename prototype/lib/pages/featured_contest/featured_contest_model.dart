import '/components/botto_nav_bar/botto_nav_bar_widget.dart';
import '/components/button/button_widget.dart';
import '/components/eligible_card_tile/eligible_card_tile_widget.dart';
import '/components/prize_row/prize_row_widget.dart';
import '/components/requirement_item/requirement_item_widget.dart';
import '/flutter_flow/flutter_flow_charts.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'featured_contest_widget.dart' show FeaturedContestWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FeaturedContestModel extends FlutterFlowModel<FeaturedContestWidget> {
  ///  Local state fields for this page.

  List<String> selectedPlayers = [];
  void addToSelectedPlayers(String item) => selectedPlayers.add(item);
  void removeFromSelectedPlayers(String item) => selectedPlayers.remove(item);
  void removeAtIndexFromSelectedPlayers(int index) =>
      selectedPlayers.removeAt(index);
  void insertAtIndexInSelectedPlayers(int index, String item) =>
      selectedPlayers.insert(index, item);
  void updateSelectedPlayersAtIndex(int index, Function(String) updateFn) =>
      selectedPlayers[index] = updateFn(selectedPlayers[index]);

  double selectedRating = 0.0;

  bool contestEntered = false;

  ///  State fields for stateful widgets in this page.

  // Model for Button component.
  late ButtonModel buttonModel1;
  // Model for EligibleCardTile.
  late EligibleCardTileModel eligibleCardTileModel1;
  // Model for EligibleCardTile.
  late EligibleCardTileModel eligibleCardTileModel2;
  // Model for EligibleCardTile.
  late EligibleCardTileModel eligibleCardTileModel3;
  // Model for EligibleCardTile.
  late EligibleCardTileModel eligibleCardTileModel4;
  // Model for EligibleCardTile.
  late EligibleCardTileModel eligibleCardTileModel5;
  // Model for EligibleCardTile.
  late EligibleCardTileModel eligibleCardTileModel6;
  // Model for EligibleCardTile.
  late EligibleCardTileModel eligibleCardTileModel7;
  // Model for EligibleCardTile.
  late EligibleCardTileModel eligibleCardTileModel8;
  // Model for PrizeRow.
  late PrizeRowModel prizeRowModel1;
  // Model for PrizeRow.
  late PrizeRowModel prizeRowModel2;
  // Model for PrizeRow.
  late PrizeRowModel prizeRowModel3;
  // Model for RequirementItem.
  late RequirementItemModel requirementItemModel1;
  // Model for RequirementItem.
  late RequirementItemModel requirementItemModel2;
  // Model for RequirementItem.
  late RequirementItemModel requirementItemModel3;
  // Model for RequirementItem component.
  late RequirementItemModel requirementItemModel4;
  // Model for Button component.
  late ButtonModel buttonModel2;
  // Model for BottoNavBar component.
  late BottoNavBarModel bottoNavBarModel;

  @override
  void initState(BuildContext context) {
    buttonModel1 = createModel(context, () => ButtonModel());
    eligibleCardTileModel1 =
        createModel(context, () => EligibleCardTileModel());
    eligibleCardTileModel2 =
        createModel(context, () => EligibleCardTileModel());
    eligibleCardTileModel3 =
        createModel(context, () => EligibleCardTileModel());
    eligibleCardTileModel4 =
        createModel(context, () => EligibleCardTileModel());
    eligibleCardTileModel5 =
        createModel(context, () => EligibleCardTileModel());
    eligibleCardTileModel6 =
        createModel(context, () => EligibleCardTileModel());
    eligibleCardTileModel7 =
        createModel(context, () => EligibleCardTileModel());
    eligibleCardTileModel8 =
        createModel(context, () => EligibleCardTileModel());
    prizeRowModel1 = createModel(context, () => PrizeRowModel());
    prizeRowModel2 = createModel(context, () => PrizeRowModel());
    prizeRowModel3 = createModel(context, () => PrizeRowModel());
    requirementItemModel1 = createModel(context, () => RequirementItemModel());
    requirementItemModel2 = createModel(context, () => RequirementItemModel());
    requirementItemModel3 = createModel(context, () => RequirementItemModel());
    requirementItemModel4 = createModel(context, () => RequirementItemModel());
    buttonModel2 = createModel(context, () => ButtonModel());
    bottoNavBarModel = createModel(context, () => BottoNavBarModel());
  }

  @override
  void dispose() {
    buttonModel1.dispose();
    eligibleCardTileModel1.dispose();
    eligibleCardTileModel2.dispose();
    eligibleCardTileModel3.dispose();
    eligibleCardTileModel4.dispose();
    eligibleCardTileModel5.dispose();
    eligibleCardTileModel6.dispose();
    eligibleCardTileModel7.dispose();
    eligibleCardTileModel8.dispose();
    prizeRowModel1.dispose();
    prizeRowModel2.dispose();
    prizeRowModel3.dispose();
    requirementItemModel1.dispose();
    requirementItemModel2.dispose();
    requirementItemModel3.dispose();
    requirementItemModel4.dispose();
    buttonModel2.dispose();
    bottoNavBarModel.dispose();
  }
}
