import 'package:flutter/foundation.dart';
import '../models/glacier.dart';
import '../db/glacier_database.dart';

class GlacierProvider with ChangeNotifier {
  final GlacierDatabase _db = GlacierDatabase();
  List<Glacier> _glaciers = [];

  List<Glacier> get glaciers => _glaciers;

  Future<void> loadGlaciers() async {
    _glaciers = await _db.getGlaciers();
    notifyListeners();
  }

  Future<void> addGlacier(Glacier glacier) async {
    await _db.insertGlacier(glacier);
    await loadGlaciers();
  }

  Future<void> updateGlacier(Glacier glacier) async {
    await _db.updateGlacier(glacier);
    await loadGlaciers();
  }

  Future<void> deleteGlacier(int id) async {
    await _db.deleteGlacier(id);
    await loadGlaciers();
  }
}