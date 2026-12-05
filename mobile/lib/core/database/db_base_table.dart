import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';

import 'db_helper.dart';

abstract class DBBaseTable {
  String get tableName;

  Future<bool> insertRecord(Map<String, dynamic> data) async {
    try {
      final db = await DBHelper.getDatabase();
      await db.insert(
        tableName,
        data,
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return true;
    } catch (e, stackTrace) {
      debugPrint('DBBaseTable.insertRecord($tableName) failed: $e\n$stackTrace');
      return false;
    }
  }

  Future<bool> updateRecord(String id, Map<String, dynamic> data) async {
    try {
      final db = await DBHelper.getDatabase();
      final count = await db.update(
        tableName,
        data,
        where: 'id = ?',
        whereArgs: [id],
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return count > 0;
    } catch (e, stackTrace) {
      debugPrint('DBBaseTable.updateRecord($tableName) failed: $e\n$stackTrace');
      return false;
    }
  }

  Future<bool> deleteRecord(String id) async {
    try {
      final db = await DBHelper.getDatabase();
      final count = await db.delete(
        tableName,
        where: 'id = ?',
        whereArgs: [id],
      );
      return count > 0;
    } catch (e, stackTrace) {
      debugPrint('DBBaseTable.deleteRecord($tableName) failed: $e\n$stackTrace');
      return false;
    }
  }

  Future<List<Map<String, dynamic>>> getRecords({
    String? where,
    List<Object?>? whereArgs,
    String? orderBy,
    int? limit,
    int? offset,
  }) async {
    try {
      final db = await DBHelper.getDatabase();
      return await db.query(
        tableName,
        where: where,
        whereArgs: whereArgs,
        orderBy: orderBy,
        limit: limit,
        offset: offset,
      );
    } catch (e, stackTrace) {
      debugPrint('DBBaseTable.getRecords($tableName) failed: $e\n$stackTrace');
      return [];
    }
  }

  Future<Map<String, dynamic>?> getRecordById(String id) async {
    try {
      final db = await DBHelper.getDatabase();
      final rows = await db.query(
        tableName,
        where: 'id = ?',
        whereArgs: [id],
        limit: 1,
      );
      return rows.isEmpty ? null : rows.first;
    } catch (e, stackTrace) {
      debugPrint('DBBaseTable.getRecordById($tableName) failed: $e\n$stackTrace');
      return null;
    }
  }

  Future<bool> clearTable() async {
    try {
      final db = await DBHelper.getDatabase();
      await db.delete(tableName);
      return true;
    } catch (e, stackTrace) {
      debugPrint('DBBaseTable.clearTable($tableName) failed: $e\n$stackTrace');
      return false;
    }
  }

  Future<bool> insertBatch(List<Map<String, dynamic>> records) async {
    if (records.isEmpty) return true;
    try {
      final db = await DBHelper.getDatabase();
      final batch = db.batch();
      for (final data in records) {
        batch.insert(
          tableName,
          data,
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
      await batch.commit(noResult: true);
      return true;
    } catch (e, stackTrace) {
      debugPrint('DBBaseTable.insertBatch($tableName) failed: $e\n$stackTrace');
      return false;
    }
  }
}
