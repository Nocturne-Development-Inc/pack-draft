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
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'featured_contest_model.dart';
export 'featured_contest_model.dart';

class FeaturedContestWidget extends StatefulWidget {
  const FeaturedContestWidget({super.key});

  static String routeName = 'FeaturedContest';
  static String routePath = '/featuredContest';

  @override
  State<FeaturedContestWidget> createState() => _FeaturedContestWidgetState();
}

class _FeaturedContestWidgetState extends State<FeaturedContestWidget> {
  late FeaturedContestModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FeaturedContestModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.selectedPlayers =
          FFAppState().sundayShowdownPlayers.toList().cast<String>();
      _model.selectedRating = FFAppState().sundayShowdownRating;
      safeSetState(() {});
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Align(
          alignment: AlignmentDirectional(0.0, -1.0),
          child: Container(
            decoration: BoxDecoration(),
            child: Container(
              width: () {
                if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                  return MediaQuery.sizeOf(context).width;
                } else if (MediaQuery.sizeOf(context).width <
                    kBreakpointMedium) {
                  return MediaQuery.sizeOf(context).width;
                } else if (MediaQuery.sizeOf(context).width <
                    kBreakpointLarge) {
                  return 600.0;
                } else {
                  return 600.0;
                }
              }(),
              child: Stack(
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 88.0),
                    child: SingleChildScrollView(
                      primary: false,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Stack(
                            alignment: AlignmentDirectional(-1.0, -1.0),
                            children: [
                              ClipRRect(
                                child: Container(
                                  height: 200.0,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Opacity(
                                        opacity: 0.3,
                                        child: CachedNetworkImage(
                                          fadeInDuration:
                                              Duration(milliseconds: 0),
                                          fadeOutDuration:
                                              Duration(milliseconds: 0),
                                          imageUrl:
                                              'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/gk92zqj24f1m/NBA_Court.jpg',
                                          width: 400.0,
                                          height: 200.0,
                                          fit: BoxFit.cover,
                                          alignment: Alignment(0.0, 0.0),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Align(
                                alignment: AlignmentDirectional(-1.0, 1.0),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      24.0, 32.0, 24.0, 32.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .tertiary,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          shape: BoxShape.rectangle,
                                        ),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  12.0, 4.0, 12.0, 4.0),
                                          child: Container(
                                            child: Text(
                                              'NBA • LIMITED TIME',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .labelSmall
                                                  .override(
                                                    font: GoogleFonts.inter(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelSmall
                                                              .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryBackground,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelSmall
                                                            .fontStyle,
                                                    lineHeight: 1.2,
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Text(
                                        'The Sunday Showdown',
                                        style: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .override(
                                              font: GoogleFonts.outfit(
                                                fontWeight: FontWeight.w900,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .headlineMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w900,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineMedium
                                                      .fontStyle,
                                              lineHeight: 1.25,
                                            ),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Column(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'ENTRY',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .labelSmall
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryText,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelSmall
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelSmall
                                                              .fontStyle,
                                                      lineHeight: 1.2,
                                                    ),
                                              ),
                                              Text(
                                                '2,500 PD',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .titleMedium
                                                    .override(
                                                      font: GoogleFonts.outfit(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleMedium
                                                              .fontStyle,
                                                      lineHeight: 1.4,
                                                    ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'PRIZE POOL',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .labelSmall
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryText,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelSmall
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelSmall
                                                              .fontStyle,
                                                      lineHeight: 1.2,
                                                    ),
                                              ),
                                              Text(
                                                '15,000 PD',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .titleMedium
                                                    .override(
                                                      font: GoogleFonts.outfit(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .success,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleMedium
                                                              .fontStyle,
                                                      lineHeight: 1.4,
                                                    ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'ENDS IN',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .labelSmall
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryText,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelSmall
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelSmall
                                                              .fontStyle,
                                                      lineHeight: 1.2,
                                                    ),
                                              ),
                                              Text(
                                                '04h 12m',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .titleMedium
                                                    .override(
                                                      font: GoogleFonts.outfit(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .tertiary,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleMedium
                                                              .fontStyle,
                                                      lineHeight: 1.4,
                                                    ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Text(
                                                'LINEUP CAP',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryText,
                                                      fontSize: 10.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                      lineHeight: 1.2,
                                                    ),
                                              ),
                                              Text(
                                                '★425',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          fontSize: 16.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                          lineHeight: 1.4,
                                                        ),
                                              ),
                                            ],
                                          ),
                                        ].divide(SizedBox(width: 24.0)),
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    15.0, 15.0, 0.0, 0.0),
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    context.pushNamed(HomeFeedWidget.routeName);
                                  },
                                  child: Icon(
                                    Icons.arrow_circle_left_rounded,
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    size: 30.0,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    20.0, 20.0, 0.0, 0.0),
                                            child: Text(
                                              'Your Lineup',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .titleMedium
                                                  .override(
                                                    font: GoogleFonts.outfit(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleMedium
                                                              .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleMedium
                                                            .fontStyle,
                                                    lineHeight: 1.4,
                                                  ),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    20.0, 0.0, 0.0, 0.0),
                                            child: Text(
                                              'LINEUP: ★${_model.selectedRating.toString()} / 425 • ${_model.selectedPlayers.length.toString()} cards',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .labelSmall
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .fontStyle,
                                                        lineHeight: 1.2,
                                                      ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 20.0, 20.0, 0.0),
                                        child: wrapWithModel(
                                          model: _model.buttonModel1,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: ButtonWidget(
                                            iconPresent: false,
                                            iconEndPresent: false,
                                            content: FFAppState()
                                                    .sundayShowdownPlayers
                                                    .isNotEmpty
                                                ? 'Edit Lineup'
                                                : 'Build Lineup',
                                            variant: 'secondary',
                                            size: 'small',
                                            fullWidth: false,
                                            loading: false,
                                            disabled: false,
                                            onTap: () async {
                                              context.pushNamed(
                                                  LineupBuilderWidget
                                                      .routeName);
                                            },
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        if (FFAppState()
                                            .sundayShowdownPlayers
                                            .contains('Luka Dončić'))
                                          wrapWithModel(
                                            model:
                                                _model.eligibleCardTileModel1,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: EligibleCardTileWidget(
                                              pct: '+12%',
                                              player: 'Luka Dončić',
                                              playerImg:
                                                  'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/g8ouj5j726mt/Luka_(Plat).png',
                                              team: 'DAL',
                                              value: '★96',
                                              isSelected: _model.selectedPlayers
                                                  .contains('Luka Dončić'),
                                              rating: 96.0,
                                              allowEditing: false,
                                              onSelect: (selectedPlayer,
                                                  selectedRating) async {
                                                if (_model.selectedPlayers
                                                    .contains(selectedPlayer)) {
                                                  _model
                                                      .removeFromSelectedPlayers(
                                                          selectedPlayer);
                                                  _model.selectedRating =
                                                      _model.selectedRating -
                                                          selectedRating;
                                                  safeSetState(() {});
                                                } else {
                                                  if ((double currentTotal,
                                                          double addedRating) {
                                                    return currentTotal +
                                                            addedRating <=
                                                        425;
                                                  }(_model.selectedRating,
                                                      selectedRating)) {
                                                    _model.addToSelectedPlayers(
                                                        selectedPlayer);
                                                    _model.selectedRating =
                                                        _model.selectedRating +
                                                            selectedRating;
                                                    safeSetState(() {});
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          'That card would push your lineup over the ★425 cap.',
                                                          style: TextStyle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                          ),
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                      ),
                                                    );
                                                  }
                                                }
                                              },
                                            ),
                                          ),
                                        if (FFAppState()
                                            .sundayShowdownPlayers
                                            .contains('Giannis Antetokounmpo'))
                                          wrapWithModel(
                                            model:
                                                _model.eligibleCardTileModel2,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: EligibleCardTileWidget(
                                              pct: '+5%',
                                              player: 'Giannis Antetokounmpo',
                                              playerImg:
                                                  'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/ge56baja67go/Giannis.png',
                                              team: 'MIL',
                                              value: '★95',
                                              isSelected: _model.selectedPlayers
                                                  .contains(
                                                      'Giannis Antetokounmpo'),
                                              rating: 95.0,
                                              allowEditing: false,
                                              onSelect: (selectedPlayer,
                                                  selectedRating) async {
                                                if (_model.selectedPlayers
                                                    .contains(selectedPlayer)) {
                                                  _model
                                                      .removeFromSelectedPlayers(
                                                          selectedPlayer);
                                                  _model.selectedRating =
                                                      _model.selectedRating -
                                                          selectedRating;
                                                  safeSetState(() {});
                                                } else {
                                                  if ((double currentTotal,
                                                          double addedRating) {
                                                    return currentTotal +
                                                            addedRating <=
                                                        425;
                                                  }(_model.selectedRating,
                                                      selectedRating)) {
                                                    _model.addToSelectedPlayers(
                                                        selectedPlayer);
                                                    _model.selectedRating =
                                                        _model.selectedRating +
                                                            selectedRating;
                                                    safeSetState(() {});
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          'That card would push your lineup over the ★425 cap.',
                                                          style: TextStyle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                          ),
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                      ),
                                                    );
                                                  }
                                                }
                                              },
                                            ),
                                          ),
                                        if (FFAppState()
                                            .sundayShowdownPlayers
                                            .contains('Joel Embiid'))
                                          wrapWithModel(
                                            model:
                                                _model.eligibleCardTileModel3,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: EligibleCardTileWidget(
                                              pct: '-2%',
                                              player: 'Joel Embiid',
                                              playerImg:
                                                  'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/qhvk78umfvra/Embiid.png',
                                              team: 'PHI',
                                              value: '★95',
                                              isSelected: _model.selectedPlayers
                                                  .contains('Joel Embiid'),
                                              rating: 95.0,
                                              allowEditing: false,
                                              onSelect: (selectedPlayer,
                                                  selectedRating) async {
                                                if (_model.selectedPlayers
                                                    .contains(selectedPlayer)) {
                                                  _model
                                                      .removeFromSelectedPlayers(
                                                          selectedPlayer);
                                                  _model.selectedRating =
                                                      _model.selectedRating -
                                                          selectedRating;
                                                  safeSetState(() {});
                                                } else {
                                                  if ((double currentTotal,
                                                          double addedRating) {
                                                    return currentTotal +
                                                            addedRating <=
                                                        425;
                                                  }(_model.selectedRating,
                                                      selectedRating)) {
                                                    _model.addToSelectedPlayers(
                                                        selectedPlayer);
                                                    _model.selectedRating =
                                                        _model.selectedRating +
                                                            selectedRating;
                                                    safeSetState(() {});
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          'That card would push your lineup over the ★425 cap.',
                                                          style: TextStyle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                          ),
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                      ),
                                                    );
                                                  }
                                                }
                                              },
                                            ),
                                          ),
                                        if (FFAppState()
                                            .sundayShowdownPlayers
                                            .contains(
                                                'Shai Gilgeous-Alexander'))
                                          wrapWithModel(
                                            model:
                                                _model.eligibleCardTileModel4,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: EligibleCardTileWidget(
                                              pct: '+24%',
                                              player: 'Shai Gilgeous-Alexander',
                                              playerImg:
                                                  'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/eomdy6sldp40/SGA.png',
                                              team: 'OKC',
                                              value: '★96',
                                              isSelected: _model.selectedPlayers
                                                  .contains(
                                                      'Shai Gilgeous-Alexander'),
                                              rating: 96.0,
                                              allowEditing: false,
                                              onSelect: (selectedPlayer,
                                                  selectedRating) async {
                                                if (_model.selectedPlayers
                                                    .contains(selectedPlayer)) {
                                                  _model
                                                      .removeFromSelectedPlayers(
                                                          selectedPlayer);
                                                  _model.selectedRating =
                                                      _model.selectedRating -
                                                          selectedRating;
                                                  safeSetState(() {});
                                                } else {
                                                  if ((double currentTotal,
                                                          double addedRating) {
                                                    return currentTotal +
                                                            addedRating <=
                                                        425;
                                                  }(_model.selectedRating,
                                                      selectedRating)) {
                                                    _model.addToSelectedPlayers(
                                                        selectedPlayer);
                                                    _model.selectedRating =
                                                        _model.selectedRating +
                                                            selectedRating;
                                                    safeSetState(() {});
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          'That card would push your lineup over the ★425 cap.',
                                                          style: TextStyle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                          ),
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                      ),
                                                    );
                                                  }
                                                }
                                              },
                                            ),
                                          ),
                                        if (FFAppState()
                                            .sundayShowdownPlayers
                                            .contains('Mikal Bridges'))
                                          wrapWithModel(
                                            model:
                                                _model.eligibleCardTileModel5,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: EligibleCardTileWidget(
                                              pct: '+7%',
                                              player: 'Mikal Bridges',
                                              playerImg:
                                                  'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/ub7n55uwkyqu/Bridges.png',
                                              team: 'NYK',
                                              value: '★84',
                                              isSelected: _model.selectedPlayers
                                                  .contains('Mikal Bridges'),
                                              rating: 84.0,
                                              allowEditing: false,
                                              onSelect: (selectedPlayer,
                                                  selectedRating) async {
                                                if (_model.selectedPlayers
                                                    .contains(selectedPlayer)) {
                                                  _model
                                                      .removeFromSelectedPlayers(
                                                          selectedPlayer);
                                                  _model.selectedRating =
                                                      _model.selectedRating -
                                                          selectedRating;
                                                  safeSetState(() {});
                                                } else {
                                                  if ((double currentTotal,
                                                          double addedRating) {
                                                    return currentTotal +
                                                            addedRating <=
                                                        425;
                                                  }(_model.selectedRating,
                                                      selectedRating)) {
                                                    _model.addToSelectedPlayers(
                                                        selectedPlayer);
                                                    _model.selectedRating =
                                                        _model.selectedRating +
                                                            selectedRating;
                                                    safeSetState(() {});
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          'That card would push your lineup over the ★425 cap.',
                                                          style: TextStyle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                          ),
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                      ),
                                                    );
                                                  }
                                                }
                                              },
                                            ),
                                          ),
                                        if (FFAppState()
                                            .sundayShowdownPlayers
                                            .contains('Austin Reaves'))
                                          wrapWithModel(
                                            model:
                                                _model.eligibleCardTileModel6,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: EligibleCardTileWidget(
                                              pct: '+6%',
                                              player: 'Austin Reaves',
                                              playerImg:
                                                  'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/gpx61qk5tvlk/Reaves.png',
                                              team: 'LAL',
                                              value: '★79',
                                              isSelected: _model.selectedPlayers
                                                  .contains('Austin Reaves'),
                                              rating: 79.0,
                                              allowEditing: false,
                                              onSelect: (selectedPlayer,
                                                  selectedRating) async {
                                                if (_model.selectedPlayers
                                                    .contains(selectedPlayer)) {
                                                  _model
                                                      .removeFromSelectedPlayers(
                                                          selectedPlayer);
                                                  _model.selectedRating =
                                                      _model.selectedRating -
                                                          selectedRating;
                                                  safeSetState(() {});
                                                } else {
                                                  if ((double currentTotal,
                                                          double addedRating) {
                                                    return currentTotal +
                                                            addedRating <=
                                                        425;
                                                  }(_model.selectedRating,
                                                      selectedRating)) {
                                                    _model.addToSelectedPlayers(
                                                        selectedPlayer);
                                                    _model.selectedRating =
                                                        _model.selectedRating +
                                                            selectedRating;
                                                    safeSetState(() {});
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          'That card would push your lineup over the ★425 cap.',
                                                          style: TextStyle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                          ),
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                      ),
                                                    );
                                                  }
                                                }
                                              },
                                            ),
                                          ),
                                        if (FFAppState()
                                            .sundayShowdownPlayers
                                            .contains('Jalen Suggs'))
                                          wrapWithModel(
                                            model:
                                                _model.eligibleCardTileModel7,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: EligibleCardTileWidget(
                                              pct: '+4%',
                                              player: 'Jalen Suggs',
                                              playerImg:
                                                  'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/1n3okfimc3aa/Suggs.png',
                                              team: 'ORL',
                                              value: '★72',
                                              isSelected: _model.selectedPlayers
                                                  .contains('Jalen Suggs'),
                                              rating: 72.0,
                                              allowEditing: false,
                                              onSelect: (selectedPlayer,
                                                  selectedRating) async {
                                                if (_model.selectedPlayers
                                                    .contains(selectedPlayer)) {
                                                  _model
                                                      .removeFromSelectedPlayers(
                                                          selectedPlayer);
                                                  _model.selectedRating =
                                                      _model.selectedRating -
                                                          selectedRating;
                                                  safeSetState(() {});
                                                } else {
                                                  if ((double currentTotal,
                                                          double addedRating) {
                                                    return currentTotal +
                                                            addedRating <=
                                                        425;
                                                  }(_model.selectedRating,
                                                      selectedRating)) {
                                                    _model.addToSelectedPlayers(
                                                        selectedPlayer);
                                                    _model.selectedRating =
                                                        _model.selectedRating +
                                                            selectedRating;
                                                    safeSetState(() {});
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          'That card would push your lineup over the ★425 cap.',
                                                          style: TextStyle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                          ),
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                      ),
                                                    );
                                                  }
                                                }
                                              },
                                            ),
                                          ),
                                        if (FFAppState()
                                            .sundayShowdownPlayers
                                            .contains('Cade Cunningham'))
                                          wrapWithModel(
                                            model:
                                                _model.eligibleCardTileModel8,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: EligibleCardTileWidget(
                                              pct: '+10%',
                                              player: 'Cade Cunningham',
                                              playerImg:
                                                  'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/epgjht5a3m1x/Cade.png',
                                              team: 'DET',
                                              value: '★89',
                                              isSelected: _model.selectedPlayers
                                                  .contains('Cade Cunningham'),
                                              rating: 89.0,
                                              allowEditing: false,
                                              onSelect: (selectedPlayer,
                                                  selectedRating) async {
                                                if (_model.selectedPlayers
                                                    .contains(selectedPlayer)) {
                                                  _model
                                                      .removeFromSelectedPlayers(
                                                          selectedPlayer);
                                                  _model.selectedRating =
                                                      _model.selectedRating -
                                                          selectedRating;
                                                  safeSetState(() {});
                                                } else {
                                                  if ((double currentTotal,
                                                          double addedRating) {
                                                    return currentTotal +
                                                            addedRating <=
                                                        425;
                                                  }(_model.selectedRating,
                                                      selectedRating)) {
                                                    _model.addToSelectedPlayers(
                                                        selectedPlayer);
                                                    _model.selectedRating =
                                                        _model.selectedRating +
                                                            selectedRating;
                                                    safeSetState(() {});
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          'That card would push your lineup over the ★425 cap.',
                                                          style: TextStyle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                          ),
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                      ),
                                                    );
                                                  }
                                                }
                                              },
                                            ),
                                          ),
                                      ].divide(SizedBox(width: 0.0)),
                                    ),
                                  ),
                                ].divide(SizedBox(height: 16.0)),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  borderRadius: BorderRadius.circular(16.0),
                                  shape: BoxShape.rectangle,
                                  border: Border.all(
                                    color:
                                        FlutterFlowTheme.of(context).alternate,
                                    width: 1.0,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(16.0),
                                  child: Container(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 12.0),
                                          child: Text(
                                            'PRIZES',
                                            style: FlutterFlowTheme.of(context)
                                                .titleSmall
                                                .override(
                                                  font: GoogleFonts.outfit(
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontStyle,
                                                  lineHeight: 1.4,
                                                ),
                                          ),
                                        ),
                                        wrapWithModel(
                                          model: _model.prizeRowModel1,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: PrizeRowWidget(
                                            amount: '15,000 PD',
                                            label: 'Winner',
                                            rank: 'option_2nd',
                                          ),
                                        ),
                                        Divider(
                                          height: 16.0,
                                          thickness: 0.5,
                                          indent: 0.0,
                                          endIndent: 0.0,
                                          color: FlutterFlowTheme.of(context)
                                              .alternate,
                                        ),
                                        wrapWithModel(
                                          model: _model.prizeRowModel2,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: PrizeRowWidget(
                                            amount: '2,500 PD',
                                            label: 'Runner Up',
                                            rank: 'option_2nd',
                                          ),
                                        ),
                                        Divider(
                                          height: 16.0,
                                          thickness: 0.5,
                                          indent: 0.0,
                                          endIndent: 0.0,
                                          color: FlutterFlowTheme.of(context)
                                              .alternate,
                                        ),
                                        wrapWithModel(
                                          model: _model.prizeRowModel3,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: PrizeRowWidget(
                                            amount: '1,000 PD',
                                            label: 'Third Place',
                                            rank: 'option_2nd',
                                          ),
                                        ),
                                      ].divide(SizedBox(height: 6.0)),
                                    ),
                                  ),
                                ),
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      borderRadius: BorderRadius.circular(16.0),
                                      shape: BoxShape.rectangle,
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .alternate,
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(16.0),
                                      child: Container(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  -1.0, -1.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 12.0),
                                                child: Text(
                                                  'ENTRY REQUIREMENTS',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .titleSmall
                                                      .override(
                                                        font:
                                                            GoogleFonts.outfit(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontStyle,
                                                        lineHeight: 1.4,
                                                      ),
                                                ),
                                              ),
                                            ),
                                            if (!FFAppState().ownsLuka)
                                              wrapWithModel(
                                                model: _model
                                                    .requirementItemModel1,
                                                updateCallback: () =>
                                                    safeSetState(() {}),
                                                child: RequirementItemWidget(
                                                  icon: Icon(
                                                    Icons.lock_outline_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    size: 16.0,
                                                  ),
                                                  text:
                                                      'Must hold at least one Luka Dončić card',
                                                ),
                                              ),
                                            if (FFAppState().ownsLuka)
                                              wrapWithModel(
                                                model: _model
                                                    .requirementItemModel2,
                                                updateCallback: () =>
                                                    safeSetState(() {}),
                                                child: RequirementItemWidget(
                                                  icon: Icon(
                                                    Icons.check_circle_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .tertiary,
                                                    size: 16.0,
                                                  ),
                                                  text:
                                                      'Must hold at least one Luka Dončić card',
                                                ),
                                              ),
                                            wrapWithModel(
                                              model:
                                                  _model.requirementItemModel3,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: RequirementItemWidget(
                                                icon: Icon(
                                                  Icons.star,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .tertiary,
                                                  size: 16.0,
                                                ),
                                                text:
                                                    'Collection Score: 1500-1999',
                                              ),
                                            ),
                                            wrapWithModel(
                                              model:
                                                  _model.requirementItemModel4,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: RequirementItemWidget(
                                                icon: Icon(
                                                  Icons.star,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .tertiary,
                                                  size: 16.0,
                                                ),
                                                text: 'Lineup Cap: ★425',
                                              ),
                                            ),
                                          ].divide(SizedBox(height: 8.0)),
                                        ),
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(height: 16.0)),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  borderRadius: BorderRadius.circular(16.0),
                                  shape: BoxShape.rectangle,
                                  border: Border.all(
                                    color:
                                        FlutterFlowTheme.of(context).alternate,
                                    width: 1.0,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(24.0),
                                  child: Container(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 12.0),
                                          child: Text(
                                            'COLLECTION INSIGHTS',
                                            style: FlutterFlowTheme.of(context)
                                                .titleSmall
                                                .override(
                                                  font: GoogleFonts.outfit(
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontStyle,
                                                  lineHeight: 1.4,
                                                ),
                                          ),
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Expanded(
                                              flex: 1,
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Top Rarity',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .labelSmall
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontStyle,
                                                          lineHeight: 1.2,
                                                        ),
                                                  ),
                                                  Text(
                                                    'Golden Rookie',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                          lineHeight: 1.5,
                                                        ),
                                                  ),
                                                ].divide(SizedBox(height: 4.0)),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Avg. Player Rating',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .labelSmall
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontStyle,
                                                          lineHeight: 1.2,
                                                        ),
                                                  ),
                                                  Text(
                                                    '★87',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                          lineHeight: 1.5,
                                                        ),
                                                  ),
                                                ].divide(SizedBox(height: 4.0)),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 16.0)),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  8.0, 0.0, 8.0, 0.0),
                                          child: Container(
                                            child: Container(
                                              height: 100.0,
                                              child: Container(
                                                height: 100.0,
                                                child: FlutterFlowBarChart(
                                                  barData: [
                                                    FFBarChartData(
                                                      yData: ([
                                                        40.0,
                                                        70.0,
                                                        55.0,
                                                        90.0
                                                      ])!,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .tertiary,
                                                    )
                                                  ],
                                                  xLabels: ([
                                                    'RC',
                                                    'Gold',
                                                    'Silver',
                                                    'Base'
                                                  ])!,
                                                  barWidth: 30.0,
                                                  barBorderRadius:
                                                      BorderRadius.circular(
                                                          4.0),
                                                  groupSpace: 12.0,
                                                  alignment: BarChartAlignment
                                                      .spaceEvenly,
                                                  chartStylingInfo:
                                                      ChartStylingInfo(
                                                    backgroundColor:
                                                        Colors.transparent,
                                                    showBorder: false,
                                                  ),
                                                  axisBounds: AxisBounds(
                                                    minY: 0.0,
                                                    maxX: 3.0,
                                                    maxY: 108.0,
                                                  ),
                                                  xAxisLabelInfo: AxisLabelInfo(
                                                    showLabels: true,
                                                    labelTextStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodySmall
                                                            .override(
                                                              font: GoogleFonts
                                                                  .inter(
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                              ),
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryText,
                                                              fontSize: 10.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontWeight,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                              lineHeight: 1.0,
                                                            ),
                                                    reservedSize: 20.0,
                                                  ),
                                                  yAxisLabelInfo: AxisLabelInfo(
                                                    reservedSize: 0.0,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ].divide(SizedBox(height: 16.0)),
                                    ),
                                  ),
                                ),
                              ),
                            ].divide(SizedBox(height: 32.0)),
                          ),
                          Stack(
                            alignment: AlignmentDirectional(0.0, 1.0),
                            children: [
                              Container(
                                height: 100.0,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      FlutterFlowTheme.of(context)
                                          .primaryBackground,
                                      Colors.transparent
                                    ],
                                    stops: [0.0, 1.0],
                                    begin: AlignmentDirectional(0.0, 1.0),
                                    end: AlignmentDirectional(0, -1.0),
                                  ),
                                  shape: BoxShape.rectangle,
                                ),
                              ),
                              Container(
                                child: Padding(
                                  padding: EdgeInsets.all(24.0),
                                  child: Container(
                                    child: wrapWithModel(
                                      model: _model.buttonModel2,
                                      updateCallback: () => safeSetState(() {}),
                                      child: ButtonWidget(
                                        iconPresent: false,
                                        iconEndPresent: false,
                                        content:
                                            FFAppState().sundayShowdownEntered
                                                ? 'Entered ✓'
                                                : 'Enter Contest Now',
                                        variant: 'primary',
                                        size: 'large',
                                        fullWidth: true,
                                        loading: false,
                                        disabled:
                                            FFAppState().sundayShowdownEntered,
                                        onTap: () async {
                                          if ((List<String> players,
                                                  double total) {
                                            return players.length == 5 &&
                                                players
                                                    .contains('Luka Dončić') &&
                                                total <= 425;
                                          }(_model.selectedPlayers.toList(),
                                              _model.selectedRating)) {
                                            _model.contestEntered = true;
                                            safeSetState(() {});
                                            FFAppState().sundayShowdownEntered =
                                                true;
                                            safeSetState(() {});
                                            FFAppState().sundayShowdownPlayers =
                                                _model.selectedPlayers
                                                    .toList()
                                                    .cast<String>();
                                            safeSetState(() {});
                                            FFAppState().sundayShowdownRating =
                                                _model.selectedRating;
                                            safeSetState(() {});
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  'Lineup locked — you’re entered!',
                                                  style: TextStyle(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                  ),
                                                ),
                                                duration: Duration(
                                                    milliseconds: 4000),
                                                backgroundColor:
                                                    FlutterFlowTheme.of(context)
                                                        .success,
                                              ),
                                            );
                                          } else {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  'Select exactly 5 cards, include Luka Dončić, and stay at or below ★425.',
                                                  style: TextStyle(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                  ),
                                                ),
                                                duration: Duration(
                                                    milliseconds: 4000),
                                                backgroundColor:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                              ),
                                            );
                                          }
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional(0.0, 1.0),
                    child: Container(
                      width: MediaQuery.sizeOf(context).width * 1.0,
                      height: 72.0,
                      decoration: BoxDecoration(),
                      child: wrapWithModel(
                        model: _model.bottoNavBarModel,
                        updateCallback: () => safeSetState(() {}),
                        child: BottoNavBarWidget(
                          activeRoute: 'Contests',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
