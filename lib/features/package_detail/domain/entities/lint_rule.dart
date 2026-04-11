import 'package:equatable/equatable.dart';
import 'quick_fix.dart';

class LintRule extends Equatable {
  final String name;
  final String anchorId;
  final String description;
  final List<String> badExamples;
  final List<String> goodExamples;
  final List<QuickFix> quickFixes;

  const LintRule({
    required this.name,
    required this.anchorId,
    required this.description,
    required this.badExamples,
    required this.goodExamples,
    required this.quickFixes,
  });

  @override
  List<Object?> get props => [
        name,
        anchorId,
        description,
        badExamples,
        goodExamples,
        quickFixes,
      ];
}
