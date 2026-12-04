import '/components/botto_nav_bar/botto_nav_bar_widget.dart';
import '/components/card_grid_item/card_grid_item_widget.dart';
import '/components/filter_chip56f42040/filter_chip56f42040_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'card_collection_model.dart';
export 'card_collection_model.dart';

class CardCollectionWidget extends StatefulWidget {
  const CardCollectionWidget({super.key});

  static String routeName = 'CardCollection';
  static String routePath = '/cardCollection';

  @override
  State<CardCollectionWidget> createState() => _CardCollectionWidgetState();
}

class _CardCollectionWidgetState extends State<CardCollectionWidget> {
  late CardCollectionModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CardCollectionModel());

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
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 70.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            shape: BoxShape.rectangle,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    24.0, 24.0, 24.0, 16.0),
                                child: Container(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text(
                                                'PACK DRAFT',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w900,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      fontSize: 18.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w900,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                      lineHeight: 1.4,
                                                    ),
                                              ),
                                            ].divide(SizedBox(width: 16.0)),
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Container(
                                                decoration: BoxDecoration(
                                                  color: Color(0xFF1A1A1A),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          9999.0),
                                                  shape: BoxShape.rectangle,
                                                  border: Border.all(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .alternate,
                                                    width: 1.0,
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 4.0, 16.0, 4.0),
                                                  child: Container(
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        Icon(
                                                          Icons
                                                              .diamond_outlined,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .tertiary,
                                                          size: 16.0,
                                                        ),
                                                        Text(
                                                          FFAppState()
                                                              .pdBalance
                                                              .toString(),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .labelLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelLarge
                                                                    .fontStyle,
                                                                lineHeight: 1.4,
                                                              ),
                                                        ),
                                                      ].divide(
                                                          SizedBox(width: 4.0)),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              FlutterFlowIconButton(
                                                borderRadius: 8.0,
                                                buttonSize: 40.0,
                                                fillColor: Colors.transparent,
                                                icon: Icon(
                                                  Icons
                                                      .notifications_none_rounded,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  size: 24.0,
                                                ),
                                                onPressed: () {
                                                  print(
                                                      'IconButton pressed ...');
                                                },
                                              ),
                                            ].divide(SizedBox(width: 16.0)),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 8.0, 0.0),
                                            child: FlutterFlowIconButton(
                                              borderRadius: 8.0,
                                              buttonSize: 40.0,
                                              fillColor: Colors.transparent,
                                              icon: Icon(
                                                Icons.account_circle_rounded,
                                                color: Color(0xFFFBFAFA),
                                                size: 24.0,
                                              ),
                                              onPressed: () async {
                                                context.pushNamed(
                                                    ProfileWidget.routeName);
                                              },
                                            ),
                                          ),
                                        ],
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
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                borderRadius:
                                                    BorderRadius.circular(12.0),
                                                shape: BoxShape.rectangle,
                                                border: Border.all(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .alternate,
                                                  width: 1.0,
                                                ),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsets.all(16.0),
                                                child: Container(
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        'Collection Score',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                  lineHeight:
                                                                      1.2,
                                                                ),
                                                      ),
                                                      Text(
                                                        FFAppState()
                                                            .collectionScore
                                                            .toString(),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .outfit(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                  lineHeight:
                                                                      1.4,
                                                                ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 4.0)),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 1,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                borderRadius:
                                                    BorderRadius.circular(12.0),
                                                shape: BoxShape.rectangle,
                                                border: Border.all(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .alternate,
                                                  width: 1.0,
                                                ),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsets.all(16.0),
                                                child: Container(
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        'Cards',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                  lineHeight:
                                                                      1.2,
                                                                ),
                                                      ),
                                                      Text(
                                                        FFAppState()
                                                            .collectionCardCount
                                                            .toString(),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .outfit(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                  lineHeight:
                                                                      1.4,
                                                                ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 4.0)),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 16.0)),
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                ),
                              ),
                              Container(
                                height: 1.0,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context).alternate,
                                  shape: BoxShape.rectangle,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: 60.0,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      24.0, 0.0, 24.0, 0.0),
                                  child: Container(
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        wrapWithModel(
                                          model:
                                              _model.filterChip56f42040Model1,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: FilterChip56f42040Widget(
                                            label: 'All Sports',
                                            selected: true,
                                          ),
                                        ),
                                        wrapWithModel(
                                          model:
                                              _model.filterChip56f42040Model2,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: FilterChip56f42040Widget(
                                            label: 'NBA',
                                            selected: false,
                                          ),
                                        ),
                                        wrapWithModel(
                                          model:
                                              _model.filterChip56f42040Model3,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: FilterChip56f42040Widget(
                                            label: 'MLB',
                                            selected: false,
                                          ),
                                        ),
                                        wrapWithModel(
                                          model:
                                              _model.filterChip56f42040Model4,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: FilterChip56f42040Widget(
                                            label: 'NHL',
                                            selected: false,
                                          ),
                                        ),
                                        wrapWithModel(
                                          model:
                                              _model.filterChip56f42040Model5,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: FilterChip56f42040Widget(
                                            label: 'Soccer',
                                            selected: false,
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 8.0)),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          height: 48.0,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      24.0, 0.0, 24.0, 0.0),
                                  child: Container(
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Sort by:',
                                          style: FlutterFlowTheme.of(context)
                                              .labelMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelMedium
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                                lineHeight: 1.3,
                                              ),
                                        ),
                                        wrapWithModel(
                                          model:
                                              _model.filterChip56f42040Model6,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: FilterChip56f42040Widget(
                                            label: 'Highest Rated',
                                            selected: false,
                                          ),
                                        ),
                                        wrapWithModel(
                                          model:
                                              _model.filterChip56f42040Model7,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: FilterChip56f42040Widget(
                                            label: 'Recent Acquisitions',
                                            selected: false,
                                          ),
                                        ),
                                        wrapWithModel(
                                          model:
                                              _model.filterChip56f42040Model8,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: FilterChip56f42040Widget(
                                            label: 'Rarity',
                                            selected: false,
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 8.0)),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Container(
                            child: SingleChildScrollView(
                              primary: false,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.all(24.0),
                                    child: Container(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          GridView(
                                            padding: EdgeInsets.zero,
                                            gridDelegate:
                                                SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 2,
                                              crossAxisSpacing: 16.0,
                                              mainAxisSpacing: 16.0,
                                              childAspectRatio: 0.72,
                                            ),
                                            primary: false,
                                            shrinkWrap: true,
                                            scrollDirection: Axis.vertical,
                                            children: [
                                              if (FFAppState().ownsLuka)
                                                wrapWithModel(
                                                  model:
                                                      _model.cardGridItemModel1,
                                                  updateCallback: () =>
                                                      safeSetState(() {}),
                                                  child: CardGridItemWidget(
                                                    imgDesc:
                                                        'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/g8ouj5j726mt/Luka_(Plat).png',
                                                    name: 'Luka Dončić',
                                                    rarity: 'Platinum',
                                                    team: 'LAL',
                                                    value: '★96',
                                                    sport: 'n_b_a',
                                                  ),
                                                ),
                                              if (FFAppState().ownsShohei)
                                                wrapWithModel(
                                                  model:
                                                      _model.cardGridItemModel2,
                                                  updateCallback: () =>
                                                      safeSetState(() {}),
                                                  child: CardGridItemWidget(
                                                    imgDesc:
                                                        'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/7oy5eeosnvw6/Shohei_(Plat).png',
                                                    name: 'Shohei Ohtani',
                                                    rarity: 'Platinum',
                                                    team: 'LAD',
                                                    value: '★98',
                                                    sport: 'n_b_a',
                                                  ),
                                                ),
                                              wrapWithModel(
                                                model:
                                                    _model.cardGridItemModel3,
                                                updateCallback: () =>
                                                    safeSetState(() {}),
                                                child: CardGridItemWidget(
                                                  imgDesc:
                                                      'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/10go8wlh5e5a/McDavid.png',
                                                  name: 'Connor McDavid',
                                                  rarity: 'Rare',
                                                  team: 'EDM',
                                                  value: '★97',
                                                  sport: 'n_h_l',
                                                ),
                                              ),
                                              wrapWithModel(
                                                model:
                                                    _model.cardGridItemModel4,
                                                updateCallback: () =>
                                                    safeSetState(() {}),
                                                child: CardGridItemWidget(
                                                  imgDesc:
                                                      'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/ge56baja67go/Giannis.png',
                                                  name: 'Giannis Antetokounmpo',
                                                  rarity: 'Rare',
                                                  team: 'MIL',
                                                  value: '★95',
                                                  sport: 'n_b_a',
                                                ),
                                              ),
                                              wrapWithModel(
                                                model:
                                                    _model.cardGridItemModel5,
                                                updateCallback: () =>
                                                    safeSetState(() {}),
                                                child: CardGridItemWidget(
                                                  imgDesc:
                                                      'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/usiu2z546kga/JT.png',
                                                  name: 'Jonathan Taylor',
                                                  rarity: 'Uncommon',
                                                  team: 'IND',
                                                  value: '★89',
                                                  sport: 'n_f_l',
                                                ),
                                              ),
                                              wrapWithModel(
                                                model:
                                                    _model.cardGridItemModel6,
                                                updateCallback: () =>
                                                    safeSetState(() {}),
                                                child: CardGridItemWidget(
                                                  imgDesc:
                                                      'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/hy9luxcp1qzw/Witt.png',
                                                  name: 'Bobby Witt Jr.',
                                                  rarity: 'Red Parallel',
                                                  team: 'KC',
                                                  value: '★91',
                                                  sport: 'n_b_a',
                                                ),
                                              ),
                                              if (FFAppState()
                                                  .ownsOpeningNightPack)
                                                wrapWithModel(
                                                  model:
                                                      _model.cardGridItemModel7,
                                                  updateCallback: () =>
                                                      safeSetState(() {}),
                                                  child: CardGridItemWidget(
                                                    imgDesc:
                                                        'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/m4d3rmkmqfeb/Larkin.png',
                                                    name: 'Dylan Larkin',
                                                    rarity: 'Common',
                                                    team: 'DET',
                                                    value: '★87',
                                                    sport: 'n_h_l',
                                                  ),
                                                ),
                                              if (FFAppState()
                                                  .ownsOpeningNightPack)
                                                wrapWithModel(
                                                  model:
                                                      _model.cardGridItemModel8,
                                                  updateCallback: () =>
                                                      safeSetState(() {}),
                                                  child: CardGridItemWidget(
                                                    imgDesc:
                                                        'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/idl711eu0jf1/Dobson.png',
                                                    name: 'Noah Dobson',
                                                    rarity: 'Common',
                                                    team: 'MTL',
                                                    value: '★86',
                                                    sport: 'n_h_l',
                                                  ),
                                                ),
                                              if (FFAppState()
                                                  .ownsOpeningNightPack)
                                                wrapWithModel(
                                                  model:
                                                      _model.cardGridItemModel9,
                                                  updateCallback: () =>
                                                      safeSetState(() {}),
                                                  child: CardGridItemWidget(
                                                    imgDesc:
                                                        'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/m0qkytg251g0/Fantilli.png',
                                                    name: 'Adam Fantilli',
                                                    rarity: 'Common',
                                                    team: 'CBJ',
                                                    value: '★88',
                                                    sport: 'n_h_l',
                                                  ),
                                                ),
                                              if (FFAppState()
                                                  .ownsOpeningNightPack)
                                                wrapWithModel(
                                                  model: _model
                                                      .cardGridItemModel10,
                                                  updateCallback: () =>
                                                      safeSetState(() {}),
                                                  child: CardGridItemWidget(
                                                    imgDesc:
                                                        'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/sjguogbouce0/Hughes.png',
                                                    name: 'Quinn Hughes',
                                                    rarity: 'Uncommon',
                                                    team: 'MIN',
                                                    value: '★94',
                                                    sport: 'n_h_l',
                                                  ),
                                                ),
                                              if (FFAppState()
                                                  .ownsOpeningNightPack)
                                                wrapWithModel(
                                                  model: _model
                                                      .cardGridItemModel11,
                                                  updateCallback: () =>
                                                      safeSetState(() {}),
                                                  child: CardGridItemWidget(
                                                    imgDesc:
                                                        'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/wfcflrgsbuf2/Pasta_(Plat).png',
                                                    name: 'David Pastrnak',
                                                    rarity: 'Platinum',
                                                    team: 'BOS',
                                                    value: '★96',
                                                    sport: 'n_h_l',
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ].divide(SizedBox(height: 24.0)),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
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
                          activeRoute: 'Collection',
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
