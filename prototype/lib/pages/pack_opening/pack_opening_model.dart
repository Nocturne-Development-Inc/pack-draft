import '/components/odds_pill/odds_pill_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'pack_opening_widget.dart' show PackOpeningWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PackOpeningModel extends FlutterFlowModel<PackOpeningWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for OddsPill.
  late OddsPillModel oddsPillModel1;
  // Model for OddsPill.
  late OddsPillModel oddsPillModel2;
  // Model for OddsPill.
  late OddsPillModel oddsPillModel3;

  @override
  void initState(BuildContext context) {
    oddsPillModel1 = createModel(context, () => OddsPillModel());
    oddsPillModel2 = createModel(context, () => OddsPillModel());
    oddsPillModel3 = createModel(context, () => OddsPillModel());
  }

  @override
  void dispose() {
    oddsPillModel1.dispose();
    oddsPillModel2.dispose();
    oddsPillModel3.dispose();
  }
}
