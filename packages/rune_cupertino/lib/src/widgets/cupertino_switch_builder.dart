import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:rune/rune.dart';

/// Builds [CupertinoSwitch] with two-way value binding.
///
/// Source arguments:
/// - `value` (`bool`) - current on/off state. Defaults to `false`.
/// - `onChanged` (`String` or closure) - dispatched with the new `bool`
///   on toggle. A missing `onChanged` leaves the switch disabled.
/// - `activeTrackColor` ([Color]?) - track color when on. `activeColor`
///   is accepted as the older name.
/// - `thumbColor` ([Color]?) - thumb color override.
final class CupertinoSwitchBuilder implements RuneWidgetBuilder {
  /// Const constructor. The builder is stateless.
  const CupertinoSwitchBuilder();

  @override
  String get typeName => 'CupertinoSwitch';

  @override
  Widget build(ResolvedArguments args, RuneContext ctx) {
    return CupertinoSwitch(
      value: args.getOr<bool>('value', false),
      onChanged: valueEventCallback<bool>(
        args.named['onChanged'],
        ctx.events,
      ),
      activeTrackColor: args.get<Color>('activeTrackColor') ??
          args.get<Color>('activeColor'),
      thumbColor: args.get<Color>('thumbColor'),
    );
  }
}
