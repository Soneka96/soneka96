import '../../domain/entities/lint_rule.dart';
import '../../domain/entities/quick_fix.dart';
import 'quick_fix_model.dart';

class LintRuleModel extends LintRule {
  const LintRuleModel({
    required super.name,
    required super.anchorId,
    required super.description,
    required super.badExamples,
    required super.goodExamples,
    required super.quickFixes,
  });

  factory LintRuleModel.fromEntity(LintRule entity) => LintRuleModel(
        name: entity.name,
        anchorId: entity.anchorId,
        description: entity.description,
        badExamples: entity.badExamples,
        goodExamples: entity.goodExamples,
        quickFixes: entity.quickFixes
            .map((qf) => QuickFixModel.fromEntity(qf))
            .toList(),
      );

  LintRule toEntity() => LintRule(
        name: name,
        anchorId: anchorId,
        description: description,
        badExamples: badExamples,
        goodExamples: goodExamples,
        quickFixes:
            quickFixes.map((qf) => QuickFix(violation: qf.violation, fix: qf.fix)).toList(),
      );
}
