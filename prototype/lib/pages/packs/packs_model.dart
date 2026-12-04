import '/components/botto_nav_bar/botto_nav_bar_widget.dart';
import '/components/filter_chip/filter_chip_widget.dart';
import '/components/pack_card/pack_card_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'packs_widget.dart' show PacksWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PacksModel extends FlutterFlowModel<PacksWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for FilterChip.
  late FilterChipModel filterChipModel1;
  // Model for FilterChip.
  late FilterChipModel filterChipModel2;
  // Model for FilterChip.
  late FilterChipModel filterChipModel3;
  // Model for FilterChip.
  late FilterChipModel filterChipModel4;
  // Model for FilterChip.
  late FilterChipModel filterChipModel5;
  // Model for PackCard.
  late PackCardModel packCardModel1;
  // Model for PackCard.
  late PackCardModel packCardModel2;
  // Model for PackCard.
  late PackCardModel packCardModel3;
  // Model for PackCard.
  late PackCardModel packCardModel4;
  // Model for BottoNavBar component.
  late BottoNavBarModel bottoNavBarModel;

  @override
  void initState(BuildContext context) {
    filterChipModel1 = createModel(context, () => FilterChipModel());
    filterChipModel2 = createModel(context, () => FilterChipModel());
    filterChipModel3 = createModel(context, () => FilterChipModel());
    filterChipModel4 = createModel(context, () => FilterChipModel());
    filterChipModel5 = createModel(context, () => FilterChipModel());
    packCardModel1 = createModel(context, () => PackCardModel());
    packCardModel2 = createModel(context, () => PackCardModel());
    packCardModel3 = createModel(context, () => PackCardModel());
    packCardModel4 = createModel(context, () => PackCardModel());
    bottoNavBarModel = createModel(context, () => BottoNavBarModel());
  }

  @override
  void dispose() {
    filterChipModel1.dispose();
    filterChipModel2.dispose();
    filterChipModel3.dispose();
    filterChipModel4.dispose();
    filterChipModel5.dispose();
    packCardModel1.dispose();
    packCardModel2.dispose();
    packCardModel3.dispose();
    packCardModel4.dispose();
    bottoNavBarModel.dispose();
  }
}
