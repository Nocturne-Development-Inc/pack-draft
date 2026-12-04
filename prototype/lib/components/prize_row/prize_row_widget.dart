import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'prize_row_model.dart';
export 'prize_row_model.dart';

class PrizeRowWidget extends StatefulWidget {
  const PrizeRowWidget({
    super.key,
    String? amount,
    String? label,
    String? rank,
  })  : this.amount = amount ?? '15,000 PD',
        this.label = label ?? 'Winner Takes All',
        this.rank = rank ?? 'option_2nd';

  final String amount;
  final String label;
  final String rank;

  @override
  State<PrizeRowWidget> createState() => _PrizeRowWidgetState();
}

class _PrizeRowWidgetState extends State<PrizeRowWidget> {
  late PrizeRowModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PrizeRowModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 18.0,
                height: 18.0,
                child: Stack(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  children: [
                    Icon(
                      Icons.workspace_premium_rounded,
                      color: valueOrDefault<Color>(
                        valueOrDefault<String>(
                                  widget!.rank,
                                  'option_2nd',
                                ) ==
                                'option_1st'
                            ? FlutterFlowTheme.of(context).tertiary
                            : FlutterFlowTheme.of(context).secondaryText,
                        FlutterFlowTheme.of(context).secondaryText,
                      ),
                      size: 18.0,
                    ),
                  ],
                ),
              ),
              Text(
                valueOrDefault<String>(
                  widget!.label,
                  'Winner Takes All',
                ),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.inter(
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).primaryText,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      lineHeight: 1.5,
                    ),
              ),
            ].divide(SizedBox(width: 8.0)),
          ),
          Text(
            valueOrDefault<String>(
              widget!.amount,
              '15,000 PD',
            ),
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.inter(
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                  color: valueOrDefault<Color>(
                    valueOrDefault<String>(
                              widget!.rank,
                              'option_2nd',
                            ) ==
                            'option_1st'
                        ? FlutterFlowTheme.of(context).success
                        : FlutterFlowTheme.of(context).primaryText,
                    FlutterFlowTheme.of(context).primaryText,
                  ),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  lineHeight: 1.5,
                ),
          ),
        ],
      ),
    );
  }
}
