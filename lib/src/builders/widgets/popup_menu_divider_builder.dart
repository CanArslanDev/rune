import 'package:material_ui/material_ui.dart';
import 'package:rune/src/builders/builder.dart';
import 'package:rune/src/builders/resolved_arguments.dart';
import 'package:rune/src/core/rune_context.dart';

/// Builds Material [PopupMenuDivider], a horizontal separator entry for a
/// [PopupMenuButton]'s `itemBuilder` return list.
///
/// Supported named arguments:
/// - `height` ([num]? coerced to double). Defaults to 16 logical pixels
///   (Flutter's own default). The other `Divider`-style slots
///   (`thickness`, `indent`, `endIndent`, `color`) are not wired yet.
final class PopupMenuDividerBuilder implements RuneWidgetBuilder {
  /// Const constructor. The builder is stateless.
  const PopupMenuDividerBuilder();

  @override
  String get typeName => 'PopupMenuDivider';

  @override
  Widget build(ResolvedArguments args, RuneContext ctx) {
    return PopupMenuDivider(
      height: args.get<num>('height')?.toDouble() ?? 16.0,
    );
  }
}
