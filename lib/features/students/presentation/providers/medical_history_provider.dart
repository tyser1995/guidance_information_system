import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../injection_container.dart';
import '../../../../database/app_database.dart';
import '../../domain/entities/medical_history_entity.dart';

final medicalHistoryProvider =
    FutureProvider.family<MedicalHistoryEntity?, String>((ref, studentId) async {
  final ds = ref.watch(medicalHistoryDataSourceProvider);
  return ds.getByStudentId(studentId);
});

class MedicalHistoryFormState {
  final bool isLoading;
  final String? error;

  const MedicalHistoryFormState({this.isLoading = false, this.error});
}

class MedicalHistoryFormNotifier
    extends FamilyNotifier<MedicalHistoryFormState, String> {
  @override
  MedicalHistoryFormState build(String studentId) =>
      const MedicalHistoryFormState();

  Future<bool> save(MedicalHistoryTableCompanion companion) async {
    state = const MedicalHistoryFormState(isLoading: true);
    try {
      final ds = ref.read(medicalHistoryDataSourceProvider);
      await ds.upsert(arg, companion);
      ref.invalidate(medicalHistoryProvider(arg));
      state = const MedicalHistoryFormState();
      return true;
    } catch (e) {
      state = MedicalHistoryFormState(error: 'Error: $e');
      return false;
    }
  }
}

final medicalHistoryFormProvider = NotifierProvider.family<
    MedicalHistoryFormNotifier, MedicalHistoryFormState, String>(
  MedicalHistoryFormNotifier.new,
);
