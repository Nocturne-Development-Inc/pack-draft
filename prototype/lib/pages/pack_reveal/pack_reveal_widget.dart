import '/components/button/button_widget.dart';
import '/components/trading_card/trading_card_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'pack_reveal_model.dart';
export 'pack_reveal_model.dart';

/// Create a premium cinematic mobile slow-reveal screen for a sports
/// trading-card app called Pack Draft.
///
/// Match the existing Pack Draft visual system exactly: black background,
/// dark charcoal surfaces, bold white typography, neon green accents, subtle
/// glow, rounded corners, clean compact spacing, and a high-end collectible
/// sports aesthetic. Design for a 393 x 852 mobile screen.
///
/// PURPOSE
///
/// This screen appears immediately after opening the “2026 Opening Night” NHL
/// pack. The reveal experience should recreate the suspense and psychology of
/// an online sports-card break. Instead of tapping to instantly flip cards,
/// the user presses and holds to slowly slide the front card upward,
/// gradually exposing the edges and visual clues of the next card underneath.
///
/// The interaction is intended to feel exciting on its own and create
/// compelling screen-recorded or livestreamed content.
///
/// PAGE STRUCTURE
///
/// - Top header with:
///   - Close X icon on the left
///   - Centered PACK DRAFT wordmark
///   - Compact balance pill on the right showing a green gem icon and 1,950
///
/// - Centered small neon-green pack label:
///   2026 OPENING NIGHT
///
/// - Large centered title:
///   YOUR PACK
///
/// - Progress label:
///   CARD 1 OF 5
///
/// - Five-segment horizontal progress indicator:
///   - First segment neon green
///   - Remaining four segments dark grey
///
/// CARD REVEAL AREA
///
/// - Create a large portrait stack of five digital trading cards centered on
/// the screen.
/// - Every card must be a separately selectable widget so individual
/// movement, visibility, and animations can be added later.
/// - The cards should be layered in a true Stack, not combined into one
/// image.
/// - The front card must be able to translate vertically upward without
/// moving any of the cards underneath.
/// - Show four additional cards behind it with very small offsets, darker
/// edges, and subtle depth shadows.
/// - Keep the stack large enough to feel important but leave room for all
/// instructions and controls without scrolling.
///
/// FRONT CARD
///
/// - Show the back of the front card.
/// - Use a premium black foil design with subtle geometric sports patterns.
/// - Add a thin neon-green edge treatment.
/// - Place the PACK DRAFT wordmark or logo in the center.
/// - Add restrained foil highlights and depth.
/// - Do not show a player yet.
///
/// NEXT CARD UNDERNEATH
///
/// - The second card must be a separate full portrait card directly beneath
/// the front card.
/// - Only a very thin lower edge of the second card should initially be
/// visible.
/// - That edge should be designed to reveal suspenseful information in stages
/// as the front card moves upward:
///   1. Rarity colour or foil treatment
///   2. League or team colour cues
///   3. Player rating
///   4. Player name and identity last
/// - Use a subtle premium rarity edge treatment, but do not fully reveal the
/// card or player on the initial screen.
///
/// INTERACTION INSTRUCTIONS
///
/// - Beneath the card stack, add bold centered text:
///   PRESS AND HOLD TO SLOW REVEAL
///
/// - Beneath it, add smaller muted text:
///   Release to pause
///
/// - Add a subtle upward motion indicator or short animated-style arrow
/// beneath the instruction to communicate that the front card will slide
/// upward.
///
/// - Include a small muted line:
///   Reveal all 5 cards to add them to your collection.
///
/// SECONDARY CONTROL
///
/// - Near the bottom, add a low-emphasis outlined button:
///   REVEAL ALL
///
/// - The slow reveal must remain the dominant interaction. REVEAL ALL should
/// be visually secondary and not compete with the card stack.
///
/// ATMOSPHERE
///
/// - Add a restrained neon-green radial glow behind the card stack.
/// - Include only a few subtle floating particles.
/// - Use depth, shadows, and foil highlights to create anticipation.
/// - Keep the screen cinematic and uncluttered.
/// - The design should feel exciting when viewed by both the player and an
/// audience watching a livestream.
///
/// TECHNICAL LAYOUT REQUIREMENTS
///
/// - Design for exactly 393 x 852 mobile dimensions.
/// - Every element must fit without scrolling, clipping, or horizontal
/// overflow.
/// - Do not use a bottom navigation bar.
/// - Build the five cards as separate widgets within one Stack.
/// - Do not flatten the card stack into a single generated image.
/// - Keep the front card, each underlying card, progress indicator,
/// instructions, and buttons separately selectable.
/// - Leave enough empty vertical space above the stack for the front card to
/// slide upward during the slow reveal.
/// - Do not place the stack inside a scrolling container.
/// - Do not add built-in tap-to-flip instructions.
/// - Do not include card prices, dollar signs, cash values, purchase
/// controls, pack odds, checkout language, tabs, carousels, or unrelated
/// sections.
class PackRevealWidget extends StatefulWidget {
  const PackRevealWidget({super.key});

  static String routeName = 'PackReveal';
  static String routePath = '/packReveal';

  @override
  State<PackRevealWidget> createState() => _PackRevealWidgetState();
}

class _PackRevealWidgetState extends State<PackRevealWidget> {
  late PackRevealModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PackRevealModel());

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
        backgroundColor: Colors.black,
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
              decoration: BoxDecoration(),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 40.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      height: 80.0,
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            20.0, 16.0, 20.0, 16.0),
                        child: Container(
                          child: Container(
                            height: 48.0,
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                FlutterFlowIconButton(
                                  borderRadius: 8.0,
                                  buttonSize: 40.0,
                                  fillColor: Colors.transparent,
                                  icon: Icon(
                                    Icons.close_rounded,
                                    color: Colors.white,
                                    size: 24.0,
                                  ),
                                  onPressed: () async {
                                    context.pushNamed(PacksWidget.routeName);
                                  },
                                ),
                                Text(
                                  'PACK DRAFT',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FontWeight.w900,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: Colors.white,
                                        fontSize: 18.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w900,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                        lineHeight: 1.4,
                                      ),
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    color: Color(0xFF1A1A1A),
                                    borderRadius: BorderRadius.circular(20.0),
                                    shape: BoxShape.rectangle,
                                    border: Border.all(
                                      color: Color(0xFF333333),
                                      width: 1.0,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        12.0, 6.0, 12.0, 6.0),
                                    child: Container(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.diamond_rounded,
                                            color: Color(0xFF00FF41),
                                            size: 16.0,
                                          ),
                                          Text(
                                            FFAppState().pdBalance.toString(),
                                            style: FlutterFlowTheme.of(context)
                                                .labelLarge
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelLarge
                                                            .fontStyle,
                                                  ),
                                                  color: Colors.white,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontStyle,
                                                  lineHeight: 1.4,
                                                ),
                                          ),
                                        ].divide(SizedBox(width: 4.0)),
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
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Color(0x1A00FF41),
                              borderRadius: BorderRadius.circular(4.0),
                              shape: BoxShape.rectangle,
                              border: Border.all(
                                color: Color(0x4D00FF41),
                                width: 1.0,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  12.0, 4.0, 12.0, 4.0),
                              child: Container(
                                child: Text(
                                  '2026 OPENING NIGHT',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FontWeight.w800,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFF00FF41),
                                        fontSize: 10.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w800,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                        lineHeight: 1.4,
                                      ),
                                ),
                              ),
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              if (_model.currentCardIndex <= 4)
                                Text(
                                  'CARD ${_model.currentCardNumber.toString()} OF 5',
                                  style: FlutterFlowTheme.of(context)
                                      .labelSmall
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFF666666),
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontStyle,
                                        lineHeight: 1.4,
                                      ),
                                ),
                              Container(
                                width: 120.0,
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                        height: 3.0,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF00FF41),
                                          borderRadius:
                                              BorderRadius.circular(2.0),
                                          shape: BoxShape.rectangle,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                        height: 3.0,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF333333),
                                          borderRadius:
                                              BorderRadius.circular(2.0),
                                          shape: BoxShape.rectangle,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                        height: 3.0,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF333333),
                                          borderRadius:
                                              BorderRadius.circular(2.0),
                                          shape: BoxShape.rectangle,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                        height: 3.0,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF333333),
                                          borderRadius:
                                              BorderRadius.circular(2.0),
                                          shape: BoxShape.rectangle,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                        height: 3.0,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF333333),
                                          borderRadius:
                                              BorderRadius.circular(2.0),
                                          shape: BoxShape.rectangle,
                                        ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 4.0)),
                                ),
                              ),
                            ].divide(SizedBox(height: 4.0)),
                          ),
                        ].divide(SizedBox(height: 8.0)),
                      ),
                    ),
                    GestureDetector(
                      onHorizontalDragEnd: (details) async {
                        if (_model.revealOffsetX <= -180.0) {
                          _model.currentCardIndex = _model.currentCardIndex + 1;
                          _model.revealOffset = 0.0;
                          _model.currentCardNumber =
                              _model.currentCardNumber + 1;
                          _model.revealOffsetX = 0.0;
                          safeSetState(() {});
                        } else if (_model.revealOffsetX >= 180.0) {
                          _model.currentCardIndex = _model.currentCardIndex + 1;
                          _model.revealOffset = 0.0;
                          _model.currentCardNumber =
                              _model.currentCardNumber + 1;
                          _model.revealOffsetX = 0.0;
                          safeSetState(() {});
                        } else {
                          _model.revealOffsetX = 0.0;
                          safeSetState(() {});
                        }
                      },
                      onHorizontalDragUpdate: (details) async {
                        _model.revealOffsetX =
                            _model.revealOffsetX + details.delta.dx;
                        safeSetState(() {});
                      },
                      onVerticalDragEnd: (details) async {
                        if (_model.revealOffset <= -260.0) {
                          _model.currentCardIndex = _model.currentCardIndex + 1;
                          _model.revealOffset = 0.0;
                          _model.currentCardNumber =
                              _model.currentCardNumber + 1;
                          safeSetState(() {});
                        } else if (_model.revealOffset > 260.0) {
                          _model.currentCardIndex = _model.currentCardIndex + 1;
                          _model.revealOffset = 0.0;
                          _model.currentCardNumber =
                              _model.currentCardNumber + 1;
                          safeSetState(() {});
                        } else {
                          _model.revealOffset = 0.0;
                          safeSetState(() {});
                        }
                      },
                      onVerticalDragUpdate: (details) async {
                        _model.revealOffset =
                            (_model.revealOffset + details.delta.dy)
                                .clamp(-300.0, 300.0)
                                .toDouble();
                        safeSetState(() {});
                      },
                      child: Stack(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        children: [
                          Opacity(
                            opacity: 0.5,
                            child: Container(
                              width: 300.0,
                              height: 300.0,
                              decoration: BoxDecoration(
                                gradient: RadialGradient(
                                  colors: [
                                    Color(0x2600FF41),
                                    Colors.transparent
                                  ],
                                  stops: [0.0, 1.0],
                                  center: Alignment(0.0, 0.0),
                                  radius: 0.5,
                                ),
                                shape: BoxShape.rectangle,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 32.0),
                            child: Container(
                              child: Visibility(
                                visible: _model.currentCardIndex <= 4,
                                child: Transform.translate(
                                  offset: Offset(
                                      _model.currentCardIndex == 4
                                          ? _model.revealOffsetX
                                          : 0.0,
                                      _model.currentCardIndex == 4
                                          ? _model.revealOffset
                                          : 0.0),
                                  child: Container(
                                    decoration: BoxDecoration(),
                                    child: wrapWithModel(
                                      model: _model.tradingCardModel1,
                                      updateCallback: () => safeSetState(() {}),
                                      child: TradingCardWidget(
                                        isBack: false,
                                        accent: FlutterFlowTheme.of(context)
                                            .tertiary,
                                        frontImage:
                                            'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/wfcflrgsbuf2/Pasta_(Plat).png',
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 24.0),
                            child: Container(
                              child: Visibility(
                                visible: _model.currentCardIndex <= 3,
                                child: Transform.translate(
                                  offset: Offset(
                                      _model.currentCardIndex == 3
                                          ? _model.revealOffsetX
                                          : 0.0,
                                      _model.currentCardIndex == 3
                                          ? _model.revealOffset
                                          : 0.0),
                                  child: Container(
                                    decoration: BoxDecoration(),
                                    child: wrapWithModel(
                                      model: _model.tradingCardModel2,
                                      updateCallback: () => safeSetState(() {}),
                                      child: TradingCardWidget(
                                        isBack: false,
                                        accent: FlutterFlowTheme.of(context)
                                            .tertiary,
                                        frontImage:
                                            'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/sjguogbouce0/Hughes.png',
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 16.0),
                            child: Container(
                              child: Visibility(
                                visible: _model.currentCardIndex <= 2,
                                child: Transform.translate(
                                  offset: Offset(
                                      _model.currentCardIndex == 2
                                          ? _model.revealOffsetX
                                          : 0.0,
                                      _model.currentCardIndex == 2
                                          ? _model.revealOffset
                                          : 0.0),
                                  child: Container(
                                    decoration: BoxDecoration(),
                                    child: wrapWithModel(
                                      model: _model.tradingCardModel3,
                                      updateCallback: () => safeSetState(() {}),
                                      child: TradingCardWidget(
                                        isBack: false,
                                        accent: FlutterFlowTheme.of(context)
                                            .tertiary,
                                        frontImage:
                                            'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/m0qkytg251g0/Fantilli.png',
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 8.0),
                            child: Container(
                              child: Visibility(
                                visible: _model.currentCardIndex <= 1,
                                child: Transform.translate(
                                  offset: Offset(
                                      _model.currentCardIndex == 1
                                          ? _model.revealOffsetX
                                          : 0.0,
                                      _model.currentCardIndex == 1
                                          ? _model.revealOffset
                                          : 0.0),
                                  child: Container(
                                    child: wrapWithModel(
                                      model: _model.tradingCardModel4,
                                      updateCallback: () => safeSetState(() {}),
                                      child: TradingCardWidget(
                                        isBack: false,
                                        accent: FlutterFlowTheme.of(context)
                                            .tertiary,
                                        frontImage:
                                            'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/idl711eu0jf1/Dobson.png',
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          if (_model.currentCardIndex == 0)
                            Transform.translate(
                              offset: Offset(
                                  _model.revealOffsetX, _model.revealOffset),
                              child: Container(
                                decoration: BoxDecoration(),
                                child: wrapWithModel(
                                  model: _model.tradingCardModel5,
                                  updateCallback: () => safeSetState(() {}),
                                  child: TradingCardWidget(
                                    isBack: false,
                                    accent:
                                        FlutterFlowTheme.of(context).tertiary,
                                    frontImage:
                                        'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/pack-draft-feed-4zdogv/assets/m4d3rmkmqfeb/Larkin.png',
                                  ),
                                ),
                              ),
                            ),
                          if (_model.currentCardIndex >= 5)
                            Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Container(
                                width: 280.0,
                                height: 400.0,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    wrapWithModel(
                                      model: _model.buttonModel,
                                      updateCallback: () => safeSetState(() {}),
                                      child: ButtonWidget(
                                        iconPresent: false,
                                        iconEndPresent: false,
                                        content: 'View Collection',
                                        variant: 'primary',
                                        size: 'large',
                                        fullWidth: true,
                                        loading: false,
                                        disabled: false,
                                        onTap: () async {
                                          if (!FFAppState()
                                              .ownsOpeningNightPack) {
                                            FFAppState().ownsOpeningNightPack =
                                                true;
                                            FFAppState().collectionCardCount =
                                                FFAppState()
                                                        .collectionCardCount +
                                                    5;
                                            FFAppState().collectionScore =
                                                FFAppState().collectionScore +
                                                    451;
                                          }

                                          context.pushNamed(
                                              CardCollectionWidget.routeName);
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        if (_model.currentCardIndex <= 4)
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.keyboard_double_arrow_left,
                                    color: Color(0xFF00FF41),
                                    size: 24.0,
                                  ),
                                  Icon(
                                    Icons.keyboard_double_arrow_up_rounded,
                                    color: Color(0xFF00FF41),
                                    size: 24.0,
                                  ),
                                  Icon(
                                    Icons.keyboard_double_arrow_down_sharp,
                                    color: Color(0xFF00FF41),
                                    size: 24.0,
                                  ),
                                  Icon(
                                    Icons.keyboard_double_arrow_right,
                                    color: Color(0xFF00FF41),
                                    size: 24.0,
                                  ),
                                ].divide(SizedBox(width: 10.0)),
                              ),
                              Text(
                                'PRESS AND HOLD TO SLOW REVEAL',
                                style: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .override(
                                      font: GoogleFonts.outfit(
                                        fontWeight: FontWeight.w900,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .fontStyle,
                                      ),
                                      color: Colors.white,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w900,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                      lineHeight: 1.4,
                                    ),
                              ),
                              Text(
                                'Release to pause',
                                style: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF666666),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontStyle,
                                      lineHeight: 1.4,
                                    ),
                              ),
                            ].divide(SizedBox(height: 4.0)),
                          ),
                        Text(
                          'Reveal all 5 cards to add them to your collection.',
                          style:
                              FlutterFlowTheme.of(context).labelSmall.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF444444),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontStyle,
                                    lineHeight: 1.4,
                                  ),
                        ),
                        Container(
                          height: 20.0,
                        ),
                      ].divide(SizedBox(height: 8.0)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
