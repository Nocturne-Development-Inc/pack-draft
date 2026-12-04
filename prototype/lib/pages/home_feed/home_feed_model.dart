import '/components/botto_nav_bar/botto_nav_bar_widget.dart';
import '/components/button/button_widget.dart';
import '/components/contest_card/contest_card_widget.dart';
import '/components/game_item/game_item_widget.dart';
import '/components/local_activity_item/local_activity_item_widget.dart';
import '/components/local_goal_item/local_goal_item_widget.dart';
import '/components/trending_card/trending_card_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'home_feed_widget.dart' show HomeFeedWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomeFeedModel extends FlutterFlowModel<HomeFeedWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for GameItem.
  late GameItemModel gameItemModel1;
  // Model for GameItem.
  late GameItemModel gameItemModel2;
  // Model for GameItem.
  late GameItemModel gameItemModel3;
  // Model for GameItem.
  late GameItemModel gameItemModel4;
  // Model for ContestCard.
  late ContestCardModel contestCardModel;
  // Model for TrendingCard.
  late TrendingCardModel trendingCardModel1;
  // Model for TrendingCard.
  late TrendingCardModel trendingCardModel2;
  // Model for TrendingCard.
  late TrendingCardModel trendingCardModel3;
  // Model for LocalGoalItem.
  late LocalGoalItemModel localGoalItemModel1;
  // Model for LocalGoalItem.
  late LocalGoalItemModel localGoalItemModel2;
  // Model for LocalGoalItem.
  late LocalGoalItemModel localGoalItemModel3;
  // Model for Button.
  late ButtonModel buttonModel;
  // Model for LocalActivityItem.
  late LocalActivityItemModel localActivityItemModel1;
  // Model for LocalActivityItem.
  late LocalActivityItemModel localActivityItemModel2;
  // Model for LocalActivityItem.
  late LocalActivityItemModel localActivityItemModel3;
  // Model for BottoNavBar component.
  late BottoNavBarModel bottoNavBarModel;

  @override
  void initState(BuildContext context) {
    gameItemModel1 = createModel(context, () => GameItemModel());
    gameItemModel2 = createModel(context, () => GameItemModel());
    gameItemModel3 = createModel(context, () => GameItemModel());
    gameItemModel4 = createModel(context, () => GameItemModel());
    contestCardModel = createModel(context, () => ContestCardModel());
    trendingCardModel1 = createModel(context, () => TrendingCardModel());
    trendingCardModel2 = createModel(context, () => TrendingCardModel());
    trendingCardModel3 = createModel(context, () => TrendingCardModel());
    localGoalItemModel1 = createModel(context, () => LocalGoalItemModel());
    localGoalItemModel2 = createModel(context, () => LocalGoalItemModel());
    localGoalItemModel3 = createModel(context, () => LocalGoalItemModel());
    buttonModel = createModel(context, () => ButtonModel());
    localActivityItemModel1 =
        createModel(context, () => LocalActivityItemModel());
    localActivityItemModel2 =
        createModel(context, () => LocalActivityItemModel());
    localActivityItemModel3 =
        createModel(context, () => LocalActivityItemModel());
    bottoNavBarModel = createModel(context, () => BottoNavBarModel());
  }

  @override
  void dispose() {
    gameItemModel1.dispose();
    gameItemModel2.dispose();
    gameItemModel3.dispose();
    gameItemModel4.dispose();
    contestCardModel.dispose();
    trendingCardModel1.dispose();
    trendingCardModel2.dispose();
    trendingCardModel3.dispose();
    localGoalItemModel1.dispose();
    localGoalItemModel2.dispose();
    localGoalItemModel3.dispose();
    buttonModel.dispose();
    localActivityItemModel1.dispose();
    localActivityItemModel2.dispose();
    localActivityItemModel3.dispose();
    bottoNavBarModel.dispose();
  }
}
