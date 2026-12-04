import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'card_back_bg_model.dart';
export 'card_back_bg_model.dart';

class CardBackBgWidget extends StatefulWidget {
  const CardBackBgWidget({
    super.key,
    double? rot,
  }) : this.rot = rot ?? -0.05;

  final double rot;

  @override
  State<CardBackBgWidget> createState() => _CardBackBgWidgetState();
}

class _CardBackBgWidgetState extends State<CardBackBgWidget> {
  late CardBackBgModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CardBackBgModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: valueOrDefault<double>(
            widget!.rot,
            -0.05,
          ) *
          (math.pi / 180),
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Container(
        width: 240.0,
        height: 340.0,
        decoration: BoxDecoration(
          color: Color(0xFF1A1A1A),
          boxShadow: [
            BoxShadow(
              blurRadius: 20.0,
              color: Colors.black,
              offset: Offset(
                0.0,
                4.0,
              ),
              spreadRadius: 0.0,
            )
          ],
          borderRadius: BorderRadius.circular(16.0),
          shape: BoxShape.rectangle,
          border: Border.all(
            color: Color(0xFF2A2A2A),
            width: 1.0,
          ),
        ),
      ),
    );
  }
}
