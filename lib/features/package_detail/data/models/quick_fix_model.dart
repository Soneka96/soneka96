import '../../domain/entities/quick_fix.dart';

class QuickFixModel extends QuickFix {
  const QuickFixModel({
    required super.violation,
    required super.fix,
  });

  factory QuickFixModel.fromEntity(QuickFix entity) =>
      QuickFixModel(violation: entity.violation, fix: entity.fix);

  QuickFix toEntity() => QuickFix(violation: violation, fix: fix);
}
