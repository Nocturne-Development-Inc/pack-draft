import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'trading_card_model.dart';
export 'trading_card_model.dart';

class TradingCardWidget extends StatefulWidget {
  const TradingCardWidget({
    super.key,
    bool? isBack,
    Color? accent,
    this.frontImage,
  })  : this.isBack = isBack ?? false,
        this.accent = accent ?? const Color(0xFF555555);

  final bool isBack;
  final Color accent;

  /// Full card-front artwork displayed when isBack is false
  final String? frontImage;

  @override
  State<TradingCardWidget> createState() => _TradingCardWidgetState();
}

class _TradingCardWidgetState extends State<TradingCardWidget> {
  late TradingCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TradingCardModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Transform.rotate(
        angle: 0.0 * (math.pi / 180),
        alignment: AlignmentDirectional(0.0, 0.0),
        child: Container(
          width: 280.0,
          height: 400.0,
          decoration: BoxDecoration(
            color: Color(0xFF1A1A1A),
            boxShadow: [
              BoxShadow(
                blurRadius: 20.0,
                color: Colors.black,
                offset: Offset(
                  0.0,
                  10.0,
                ),
                spreadRadius: 5.0,
              )
            ],
            borderRadius: BorderRadius.circular(20.0),
            shape: BoxShape.rectangle,
            border: Border.all(
              color: valueOrDefault<Color>(
                valueOrDefault<bool>(
                  widget!.isBack,
                  false,
                )
                    ? Color(0xFF333333)
                    : Color(0x00000000),
                Color(0xFF555555),
              ),
              width: 2.0,
            ),
          ),
          child: Stack(
            alignment: AlignmentDirectional(-1.0, -1.0),
            children: [
              Opacity(
                opacity: 0.8,
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xFF111111),
                    borderRadius: BorderRadius.circular(18.0),
                    shape: BoxShape.rectangle,
                  ),
                  child: Stack(
                    children: [
                      if (widget!.isBack)
                        Opacity(
                          opacity: 0.3,
                          child: Align(
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Image.asset(
                              'assets/images/Pack_Reveal.png',
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                              alignment: Alignment(0.0, 0.0),
                            ),
                          ),
                        ),
                      if (!widget!.isBack)
                        Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Image.network(
                            widget!.frontImage!,
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                            alignment: Alignment(0.0, 0.0),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 120.0,
                    height: 120.0,
                    decoration: BoxDecoration(),
                    alignment: AlignmentDirectional(0.0, 0.0),
                  ),
                ].divide(SizedBox(height: 16.0)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
