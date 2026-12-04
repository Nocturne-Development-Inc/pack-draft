import '/components/botto_nav_bar/botto_nav_bar_widget.dart';
import '/components/contest_row/contest_row_widget.dart';
import '/components/contest_single/contest_single_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'contests_widget.dart' show ContestsWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ContestsModel extends FlutterFlowModel<ContestsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for FeaturedContest.
  late ContestSingleModel featuredContestModel;
  // Model for ContestRow.
  late ContestRowModel contestRowModel1;
  // Model for ContestRow.
  late ContestRowModel contestRowModel2;
  // Model for ContestRow.
  late ContestRowModel contestRowModel3;
  // Model for ContestRow.
  late ContestRowModel contestRowModel4;
  // Model for BottoNavBar component.
  late BottoNavBarModel bottoNavBarModel;

  @override
  void initState(BuildContext context) {
    featuredContestModel = createModel(context, () => ContestSingleModel());
    contestRowModel1 = createModel(context, () => ContestRowModel());
    contestRowModel2 = createModel(context, () => ContestRowModel());
    contestRowModel3 = createModel(context, () => ContestRowModel());
    contestRowModel4 = createModel(context, () => ContestRowModel());
    bottoNavBarModel = createModel(context, () => BottoNavBarModel());
  }

  @override
  void dispose() {
    featuredContestModel.dispose();
    contestRowModel1.dispose();
    contestRowModel2.dispose();
    contestRowModel3.dispose();
    contestRowModel4.dispose();
    bottoNavBarModel.dispose();
  }
}
