import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  /// Tracks whether the user entered Sunday Showdown
  bool _sundayShowdownEntered = false;
  bool get sundayShowdownEntered => _sundayShowdownEntered;
  set sundayShowdownEntered(bool value) {
    _sundayShowdownEntered = value;
  }

  /// Stores the submitted Sunday Showdown lineup
  List<String> _sundayShowdownPlayers = [];
  List<String> get sundayShowdownPlayers => _sundayShowdownPlayers;
  set sundayShowdownPlayers(List<String> value) {
    _sundayShowdownPlayers = value;
  }

  void addToSundayShowdownPlayers(String value) {
    sundayShowdownPlayers.add(value);
  }

  void removeFromSundayShowdownPlayers(String value) {
    sundayShowdownPlayers.remove(value);
  }

  void removeAtIndexFromSundayShowdownPlayers(int index) {
    sundayShowdownPlayers.removeAt(index);
  }

  void updateSundayShowdownPlayersAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    sundayShowdownPlayers[index] = updateFn(_sundayShowdownPlayers[index]);
  }

  void insertAtIndexInSundayShowdownPlayers(int index, String value) {
    sundayShowdownPlayers.insert(index, value);
  }

  /// Stores the submitted Sunday Showdown lineup rating
  double _sundayShowdownRating = 0.0;
  double get sundayShowdownRating => _sundayShowdownRating;
  set sundayShowdownRating(double value) {
    _sundayShowdownRating = value;
  }

  /// Tracks whether Shohei Ohtani was purchased
  bool _ownsShohei = false;
  bool get ownsShohei => _ownsShohei;
  set ownsShohei(bool value) {
    _ownsShohei = value;
  }

  /// Current prototype Pack Draft balance
  int _pdBalance = 12450;
  int get pdBalance => _pdBalance;
  set pdBalance(int value) {
    _pdBalance = value;
  }

  /// Whether the user owns the Luka Dončić Marketplace card
  bool _ownsLuka = false;
  bool get ownsLuka => _ownsLuka;
  set ownsLuka(bool value) {
    _ownsLuka = value;
  }

  /// Current number of cards in the user's collection
  int _collectionCardCount = 142;
  int get collectionCardCount => _collectionCardCount;
  set collectionCardCount(int value) {
    _collectionCardCount = value;
  }

  /// Current total Collection Score
  ///
  /// Tell me when it’s created.
  int _collectionScore = 1742;
  int get collectionScore => _collectionScore;
  set collectionScore(int value) {
    _collectionScore = value;
  }

  /// True after the five-card NHL Opening Night pack has been completed and
  /// added to Collection
  bool _ownsOpeningNightPack = false;
  bool get ownsOpeningNightPack => _ownsOpeningNightPack;
  set ownsOpeningNightPack(bool value) {
    _ownsOpeningNightPack = value;
  }
}
