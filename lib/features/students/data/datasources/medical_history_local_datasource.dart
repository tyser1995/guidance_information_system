import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../../../../database/app_database.dart';
import '../../domain/entities/medical_history_entity.dart';

class MedicalHistoryLocalDataSource {
  final AppDatabase _db;
  final _uuid = const Uuid();

  MedicalHistoryLocalDataSource(this._db);

  Future<MedicalHistoryEntity?> getByStudentId(String studentId) async {
    final row = await (_db.select(_db.medicalHistoryTable)
          ..where((t) => t.studentId.equals(studentId)))
        .getSingleOrNull();
    if (row == null) return null;
    return _mapToEntity(row);
  }

  Future<MedicalHistoryEntity> upsert(
      String studentId, MedicalHistoryTableCompanion data) async {
    final existing = await (_db.select(_db.medicalHistoryTable)
          ..where((t) => t.studentId.equals(studentId)))
        .getSingleOrNull();

    if (existing != null) {
      final updated = data.copyWith(updatedAt: Value(DateTime.now()));
      await (_db.update(_db.medicalHistoryTable)
            ..where((t) => t.studentId.equals(studentId)))
          .write(updated);
      final row = await (_db.select(_db.medicalHistoryTable)
            ..where((t) => t.studentId.equals(studentId)))
          .getSingle();
      return _mapToEntity(row);
    } else {
      final id = _uuid.v4();
      final companion = data.copyWith(
        id: Value(id),
        studentId: Value(studentId),
        createdAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
      );
      await _db.into(_db.medicalHistoryTable).insert(companion);
      final row = await (_db.select(_db.medicalHistoryTable)
            ..where((t) => t.id.equals(id)))
          .getSingle();
      return _mapToEntity(row);
    }
  }

  Future<void> deleteByStudentId(String studentId) async {
    await (_db.delete(_db.medicalHistoryTable)
          ..where((t) => t.studentId.equals(studentId)))
        .go();
  }

  MedicalHistoryEntity _mapToEntity(MedicalHistoryTableData d) =>
      MedicalHistoryEntity(
        id: d.id,
        studentId: d.studentId,
        illnesses: d.illnesses,
        medications: d.medications,
        allergies: d.allergies,
        conditions: d.conditions,
        createdAt: d.createdAt,
        updatedAt: d.updatedAt,
      );
}
