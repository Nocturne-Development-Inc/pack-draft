import '/components/balance_item/balance_item_widget.dart';
import '/components/botto_nav_bar/botto_nav_bar_widget.dart';
import '/components/button/button_widget.dart';
import '/components/settings_row/settings_row_widget.dart';
import '/components/stat_card/stat_card_widget.dart';
import '/flutter_flow/flutter_flow_charts.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'profile_widget.dart' show ProfileWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProfileModel extends FlutterFlowModel<ProfileWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for StatCard.
  late StatCardModel statCardModel1;
  // Model for StatCard.
  late StatCardModel statCardModel2;
  // Model for StatCard.
  late StatCardModel statCardModel3;
  // Model for Button.
  late ButtonModel buttonModel1;
  // Model for BalanceItem.
  late BalanceItemModel balanceItemModel1;
  // Model for BalanceItem.
  late BalanceItemModel balanceItemModel2;
  // Model for BalanceItem.
  late BalanceItemModel balanceItemModel3;
  // Model for SettingsRow.
  late SettingsRowModel settingsRowModel1;
  // Model for SettingsRow.
  late SettingsRowModel settingsRowModel2;
  // Model for SettingsRow.
  late SettingsRowModel settingsRowModel3;
  // Model for SettingsRow.
  late SettingsRowModel settingsRowModel4;
  // Model for Button.
  late ButtonModel buttonModel2;
  // Model for BottoNavBar component.
  late BottoNavBarModel bottoNavBarModel;

  @override
  void initState(BuildContext context) {
    statCardModel1 = createModel(context, () => StatCardModel());
    statCardModel2 = createModel(context, () => StatCardModel());
    statCardModel3 = createModel(context, () => StatCardModel());
    buttonModel1 = createModel(context, () => ButtonModel());
    balanceItemModel1 = createModel(context, () => BalanceItemModel());
    balanceItemModel2 = createModel(context, () => BalanceItemModel());
    balanceItemModel3 = createModel(context, () => BalanceItemModel());
    settingsRowModel1 = createModel(context, () => SettingsRowModel());
    settingsRowModel2 = createModel(context, () => SettingsRowModel());
    settingsRowModel3 = createModel(context, () => SettingsRowModel());
    settingsRowModel4 = createModel(context, () => SettingsRowModel());
    buttonModel2 = createModel(context, () => ButtonModel());
    bottoNavBarModel = createModel(context, () => BottoNavBarModel());
  }

  @override
  void dispose() {
    statCardModel1.dispose();
    statCardModel2.dispose();
    statCardModel3.dispose();
    buttonModel1.dispose();
    balanceItemModel1.dispose();
    balanceItemModel2.dispose();
    balanceItemModel3.dispose();
    settingsRowModel1.dispose();
    settingsRowModel2.dispose();
    settingsRowModel3.dispose();
    settingsRowModel4.dispose();
    buttonModel2.dispose();
    bottoNavBarModel.dispose();
  }
}
