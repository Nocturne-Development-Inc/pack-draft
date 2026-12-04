import '/components/button/button_widget.dart';
import '/components/eligible_card_tile/eligible_card_tile_widget.dart';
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
import 'lineup_builder_model.dart';
export 'lineup_builder_model.dart';

class LineupBuilderWidget extends StatefulWidget {
  const LineupBuilderWidget({super.key});

  static String routeName = 'LineupBuilder';
  static String routePath = '/lineupBuilder';

  @override
  State<LineupBuilderWidget> createState() => _LineupBuilderWidgetState();
}

class _LineupBuilderWidgetState extends State<LineupBuilderWidget> {
  late LineupBuilderModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LineupBuilderModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.lineupIsSaved = FFAppState().sundayShowdownPlayers.isNotEmpty;
      safeSetState(() {});
      _model.selectedRating = FFAppState().sundayShowdownRating;
      _model.selectedPlayers =
          FFAppState().sundayShowdownPlayers.toList().cast<String>();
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
                  SingleChildScrollView(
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
                                height: 150.0,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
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
                                        height: 150.0,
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
                                  crossAxisAlignment: CrossAxisAlignment.center,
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
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            12.0, 4.0, 12.0, 4.0),
                                        child: Container(
                                          child: Text(
                                            'SELECT 5 PLAYERS',
                                            style: FlutterFlowTheme.of(context)
                                                .labelSmall
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight: FontWeight.bold,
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
                                    Align(
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Text(
                                        'The Sunday Showdown',
                                        textAlign: TextAlign.center,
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
                                  context.pop();
                                },
                                child: Icon(
                                  Icons.arrow_circle_left,
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                  size: 30.0,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.all(24.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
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
                                          Text(
                                            'Your Eligible Cards',
                                            style: FlutterFlowTheme.of(context)
                                                .titleMedium
                                                .override(
                                                  font: GoogleFonts.outfit(
                                                    fontWeight: FontWeight.bold,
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
                                          Text(
                                            'LINEUP: ★${_model.selectedRating.toString()} / 425 • ${_model.selectedPlayers.length.toString()} cards',
                                            style: FlutterFlowTheme.of(context)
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
                                                  color: FlutterFlowTheme.of(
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
                                        ],
                                      ),
                                      wrapWithModel(
                                        model: _model.buttonModel1,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: ButtonWidget(
                                          iconPresent: false,
                                          iconEndPresent: false,
                                          content: 'Clear',
                                          variant: 'secondary',
                                          size: 'small',
                                          fullWidth: false,
                                          loading: false,
                                          disabled: false,
                                          onTap: () async {
                                            _model.selectedPlayers = [];
                                            _model.selectedRating = 0.0;
                                            _model.lineupIsSaved = false;
                                            safeSetState(() {});
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                  Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          15.0, 0.0, 0.0, 20.0),
                                      child: Wrap(
                                        spacing: 0.0,
                                        runSpacing: 0.0,
                                        alignment: WrapAlignment.center,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.start,
                                        direction: Axis.horizontal,
                                        runAlignment: WrapAlignment.start,
                                        verticalDirection:
                                            VerticalDirection.down,
                                        clipBehavior: Clip.none,
                                        children: [
                                          if (FFAppState().ownsLuka)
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
                                                team: 'LAL',
                                                value: '★96',
                                                isSelected: _model
                                                    .selectedPlayers
                                                    .contains('Luka Dončić'),
                                                rating: 96.0,
                                                allowEditing: true,
                                                onSelect: (selectedPlayer,
                                                    selectedRating) async {
                                                  if (_model.selectedPlayers
                                                      .contains(
                                                          selectedPlayer)) {
                                                    _model
                                                        .removeFromSelectedPlayers(
                                                            selectedPlayer);
                                                    _model.selectedRating =
                                                        _model.selectedRating -
                                                            selectedRating;
                                                    _model.lineupIsSaved =
                                                        false;
                                                    safeSetState(() {});
                                                  } else {
                                                    if ((double currentTotal,
                                                            double addedRating) {
                                                      return currentTotal +
                                                              addedRating <=
                                                          425;
                                                    }(_model.selectedRating,
                                                        selectedRating)) {
                                                      _model
                                                          .addToSelectedPlayers(
                                                              selectedPlayer);
                                                      _model.selectedRating =
                                                          _model.selectedRating +
                                                              selectedRating;
                                                      _model.lineupIsSaved =
                                                          false;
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
                                                              milliseconds:
                                                                  4000),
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
                                              allowEditing: true,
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
                                                  _model.lineupIsSaved = false;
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
                                                    _model.lineupIsSaved =
                                                        false;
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
                                              allowEditing: true,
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
                                                  _model.lineupIsSaved = false;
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
                                                    _model.lineupIsSaved =
                                                        false;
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
                                              allowEditing: true,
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
                                                  _model.lineupIsSaved = false;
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
                                                    _model.lineupIsSaved =
                                                        false;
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
                                              allowEditing: true,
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
                                                  _model.lineupIsSaved = false;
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
                                                    _model.lineupIsSaved =
                                                        false;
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
                                              allowEditing: true,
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
                                                  _model.lineupIsSaved = false;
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
                                                    _model.lineupIsSaved =
                                                        false;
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
                                              allowEditing: true,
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
                                                  _model.lineupIsSaved = false;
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
                                                    _model.lineupIsSaved =
                                                        false;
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
                                              allowEditing: true,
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
                                                  _model.lineupIsSaved = false;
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
                                                    _model.lineupIsSaved =
                                                        false;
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
                                        ],
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(height: 16.0)),
                              ),
                              Container(
                                height: 100.0,
                              ),
                            ].divide(SizedBox(height: 32.0)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional(0.0, 1.0),
                    child: Stack(
                      alignment: AlignmentDirectional(0.0, 1.0),
                      children: [
                        Container(
                          height: 100.0,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                FlutterFlowTheme.of(context).primaryBackground,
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
                          height: 150.0,
                          decoration: BoxDecoration(
                            color:
                                FlutterFlowTheme.of(context).primaryBackground,
                            border: Border(
                              top: BorderSide(
                                color: FlutterFlowTheme.of(context).primary,
                              ),
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(24.0),
                            child: Container(
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Text(
                                    'LINEUP STATUS',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          fontSize: 12.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        _model.selectedPlayers
                                                .contains('Luka Dončić')
                                            ? '✓ LUKA'
                                            : '○ LUKA',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color: _model.selectedPlayers
                                                      .contains('Luka Dončić')
                                                  ? FlutterFlowTheme.of(context)
                                                      .success
                                                  : FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              fontSize: 10.0,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                      Text(
                                        _model.selectedPlayers.length == 5
                                            ? '✓ 5 CARDS'
                                            : '○ 5 CARDS',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color: _model.selectedPlayers
                                                          .length ==
                                                      5
                                                  ? FlutterFlowTheme.of(context)
                                                      .success
                                                  : FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              fontSize: 10.0,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                      Text(
                                        (double totalRating) {
                                          return totalRating <= 425;
                                        }(_model.selectedRating)
                                            ? '✓ UNDER CAP'
                                            : '✕ OVER CAP',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color: (double totalRating) {
                                                return totalRating <= 425;
                                              }(_model.selectedRating)
                                                  ? FlutterFlowTheme.of(context)
                                                      .success
                                                  : FlutterFlowTheme.of(context)
                                                      .error,
                                              fontSize: 10.0,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ],
                                  ),
                                  wrapWithModel(
                                    model: _model.buttonModel2,
                                    updateCallback: () => safeSetState(() {}),
                                    child: ButtonWidget(
                                      iconPresent: false,
                                      iconEndPresent: false,
                                      content: _model.lineupIsSaved
                                          ? 'Lineup Set ✓'
                                          : 'Save Lineup',
                                      variant: 'primary',
                                      size: 'medium',
                                      fullWidth: true,
                                      loading: false,
                                      disabled: (bool hasLuka,
                                              int selectedCount,
                                              double totalRating) {
                                        return !hasLuka ||
                                            selectedCount != 5 ||
                                            totalRating > 425;
                                      }(
                                          _model.selectedPlayers
                                              .contains('Luka Dončić'),
                                          _model.selectedPlayers.length,
                                          _model.selectedRating),
                                      onTap: () async {
                                        FFAppState().sundayShowdownPlayers =
                                            _model.selectedPlayers
                                                .toList()
                                                .cast<String>();
                                        safeSetState(() {});
                                        FFAppState().sundayShowdownRating =
                                            _model.selectedRating;
                                        safeSetState(() {});
                                        _model.lineupIsSaved = true;
                                        safeSetState(() {});

                                        context.goNamed(
                                            FeaturedContestWidget.routeName);
                                      },
                                    ),
                                  ),
                                ].divide(SizedBox(height: 15.0)),
                              ),
                            ),
                          ),
                        ),
                      ],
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
