import 'package:material_ui/material_ui.dart';
import 'package:rune/src/registry/constant_registry.dart';

/// Seeds [registry] with the Phase-2a default constants:
/// - Every `Colors` member that is a plain `Color` value (including the
///   base tone of each `MaterialColor`, which is itself a `Color`).
/// - All enum values in: `MainAxisAlignment`, `CrossAxisAlignment`,
///   `MainAxisSize`, `TextAlign`, `BoxFit`, `StackFit`, `Axis`,
///   `TextOverflow`, `BoxShape`, `FlexFit`, `WrapAlignment`,
///   `WrapCrossAlignment`, `BottomNavigationBarType`, `Clip`,
///   `AutovalidateMode`.
/// - The nine aligned-singleton `Alignment` values.
/// - The `FontWeight` weights `w100..w900`, `normal`, and `bold`.
/// - `EdgeInsets.zero`.
/// - The nine canonical `Curves.*` static instances used by the
///   animated widgets (`linear`, `easeIn`, `easeOut`, `easeInOut`,
///   `bounceIn`, `bounceOut`, `elasticIn`, `elasticOut`,
///   `fastOutSlowIn`).
///
/// Calling this twice on the same registry throws `StateError` via the
/// underlying [ConstantRegistry.register] duplicate guard.
void registerPhase2aConstants(ConstantRegistry registry) {
  _registerColors(registry);
  _registerMainAxisAlignment(registry);
  _registerCrossAxisAlignment(registry);
  _registerMainAxisSize(registry);
  _registerTextAlign(registry);
  _registerTextOverflow(registry);
  _registerAlignment(registry);
  _registerBoxFit(registry);
  _registerStackFit(registry);
  _registerAxis(registry);
  _registerFontWeight(registry);
  _registerBoxShape(registry); // Phase 2b addition
  _registerFlexFit(registry);
  _registerWrapAlignment(registry);
  _registerWrapCrossAlignment(registry);
  _registerEdgeInsetsSingletons(registry);
  _registerCurves(registry);
  _registerBottomNavigationBarType(registry);
  _registerCrossFadeState(registry);
  _registerClip(registry);
  _registerDecorationPosition(registry);
  _registerListTileControlAffinity(registry);
  _registerNavigationRailLabelType(registry);
  _registerConnectionState(registry);
  _registerOrientation(registry);
  _registerSnackBarBehavior(registry);
  _registerThemeMode(registry);
  _registerBrightness(registry);
  _registerMaterialTapTargetSize(registry);
  _registerAutovalidateMode(registry);
  _registerDismissDirection(registry);
  _registerStepperType(registry);
  _registerStepState(registry);
  _registerAnimationStatus(registry);
  _registerBorderStyle(registry); // v1.21.0
  _registerTileMode(registry); // v1.21.0
}

void _registerBorderStyle(ConstantRegistry r) {
  r.registerAll('BorderStyle', const <String, Object?>{
    'none': BorderStyle.none,
    'solid': BorderStyle.solid,
  });
}

void _registerTileMode(ConstantRegistry r) {
  r.registerAll('TileMode', const <String, Object?>{
    'clamp': TileMode.clamp,
    'repeated': TileMode.repeated,
    'mirror': TileMode.mirror,
    'decal': TileMode.decal,
  });
}

// Registers every Colors member that is a concrete Color value.
void _registerColors(ConstantRegistry r) {
  r.registerAll('Colors', <String, Object?>{
    'transparent': Colors.transparent,
    'white': Colors.white,
    'white70': Colors.white70,
    'white60': Colors.white60,
    'white54': Colors.white54,
    'white38': Colors.white38,
    'white30': Colors.white30,
    'white24': Colors.white24,
    'white12': Colors.white12,
    'white10': Colors.white10,
    'black': Colors.black,
    'black87': Colors.black87,
    'black54': Colors.black54,
    'black45': Colors.black45,
    'black38': Colors.black38,
    'black26': Colors.black26,
    'black12': Colors.black12,
    'red': Colors.red,
    'redAccent': Colors.redAccent,
    'pink': Colors.pink,
    'pinkAccent': Colors.pinkAccent,
    'purple': Colors.purple,
    'purpleAccent': Colors.purpleAccent,
    'deepPurple': Colors.deepPurple,
    'deepPurpleAccent': Colors.deepPurpleAccent,
    'indigo': Colors.indigo,
    'indigoAccent': Colors.indigoAccent,
    'blue': Colors.blue,
    'blueAccent': Colors.blueAccent,
    'lightBlue': Colors.lightBlue,
    'lightBlueAccent': Colors.lightBlueAccent,
    'cyan': Colors.cyan,
    'cyanAccent': Colors.cyanAccent,
    'teal': Colors.teal,
    'tealAccent': Colors.tealAccent,
    'green': Colors.green,
    'greenAccent': Colors.greenAccent,
    'lightGreen': Colors.lightGreen,
    'lightGreenAccent': Colors.lightGreenAccent,
    'lime': Colors.lime,
    'limeAccent': Colors.limeAccent,
    'yellow': Colors.yellow,
    'yellowAccent': Colors.yellowAccent,
    'amber': Colors.amber,
    'amberAccent': Colors.amberAccent,
    'orange': Colors.orange,
    'orangeAccent': Colors.orangeAccent,
    'deepOrange': Colors.deepOrange,
    'deepOrangeAccent': Colors.deepOrangeAccent,
    'brown': Colors.brown,
    'grey': Colors.grey,
    'blueGrey': Colors.blueGrey,
  });
}

// Registers all MainAxisAlignment enum values by name.
void _registerMainAxisAlignment(ConstantRegistry r) {
  r.registerAll('MainAxisAlignment', <String, Object?>{
    for (final v in MainAxisAlignment.values) v.name: v,
  });
}

// Registers all CrossAxisAlignment enum values by name.
void _registerCrossAxisAlignment(ConstantRegistry r) {
  r.registerAll('CrossAxisAlignment', <String, Object?>{
    for (final v in CrossAxisAlignment.values) v.name: v,
  });
}

// Registers all MainAxisSize enum values by name.
void _registerMainAxisSize(ConstantRegistry r) {
  r.registerAll('MainAxisSize', <String, Object?>{
    for (final v in MainAxisSize.values) v.name: v,
  });
}

// Registers all TextAlign enum values by name.
void _registerTextAlign(ConstantRegistry r) {
  r.registerAll('TextAlign', <String, Object?>{
    for (final v in TextAlign.values) v.name: v,
  });
}

// Registers all TextOverflow enum values by name.
void _registerTextOverflow(ConstantRegistry r) {
  r.registerAll('TextOverflow', <String, Object?>{
    for (final v in TextOverflow.values) v.name: v,
  });
}

// Registers the nine named Alignment singletons.
void _registerAlignment(ConstantRegistry r) {
  r.registerAll('Alignment', const <String, Object?>{
    'topLeft': Alignment.topLeft,
    'topCenter': Alignment.topCenter,
    'topRight': Alignment.topRight,
    'centerLeft': Alignment.centerLeft,
    'center': Alignment.center,
    'centerRight': Alignment.centerRight,
    'bottomLeft': Alignment.bottomLeft,
    'bottomCenter': Alignment.bottomCenter,
    'bottomRight': Alignment.bottomRight,
  });
}

// Registers all BoxFit enum values by name.
void _registerBoxFit(ConstantRegistry r) {
  r.registerAll('BoxFit', <String, Object?>{
    for (final v in BoxFit.values) v.name: v,
  });
}

// Registers all StackFit enum values by name.
void _registerStackFit(ConstantRegistry r) {
  r.registerAll('StackFit', <String, Object?>{
    for (final v in StackFit.values) v.name: v,
  });
}

// Registers all Axis enum values by name.
void _registerAxis(ConstantRegistry r) {
  r.registerAll('Axis', <String, Object?>{
    for (final v in Axis.values) v.name: v,
  });
}

// Registers FontWeight weights w100-w900, normal, and bold.
void _registerFontWeight(ConstantRegistry r) {
  r.registerAll('FontWeight', const <String, Object?>{
    'w100': FontWeight.w100,
    'w200': FontWeight.w200,
    'w300': FontWeight.w300,
    'w400': FontWeight.w400,
    'w500': FontWeight.w500,
    'w600': FontWeight.w600,
    'w700': FontWeight.w700,
    'w800': FontWeight.w800,
    'w900': FontWeight.w900,
    'normal': FontWeight.normal,
    'bold': FontWeight.bold,
  });
}

// Registers all BoxShape enum values by name.
void _registerBoxShape(ConstantRegistry r) {
  r.registerAll('BoxShape', <String, Object?>{
    for (final v in BoxShape.values) v.name: v,
  });
}

// Registers all FlexFit enum values by name.
void _registerFlexFit(ConstantRegistry r) {
  r.registerAll('FlexFit', <String, Object?>{
    for (final v in FlexFit.values) v.name: v,
  });
}

// Registers all WrapAlignment enum values by name.
void _registerWrapAlignment(ConstantRegistry r) {
  r.registerAll('WrapAlignment', <String, Object?>{
    for (final v in WrapAlignment.values) v.name: v,
  });
}

// Registers all WrapCrossAlignment enum values by name.
void _registerWrapCrossAlignment(ConstantRegistry r) {
  r.registerAll('WrapCrossAlignment', <String, Object?>{
    for (final v in WrapCrossAlignment.values) v.name: v,
  });
}

// Registers EdgeInsets.zero singleton.
void _registerEdgeInsetsSingletons(ConstantRegistry r) {
  r.register('EdgeInsets', 'zero', EdgeInsets.zero);
}

// Registers the nine canonical Curves.* static instances the animated
// widget builders default to.
void _registerCurves(ConstantRegistry r) {
  r.registerAll('Curves', <String, Object?>{
    'linear': Curves.linear,
    'easeIn': Curves.easeIn,
    'easeOut': Curves.easeOut,
    'easeInOut': Curves.easeInOut,
    'bounceIn': Curves.bounceIn,
    'bounceOut': Curves.bounceOut,
    'elasticIn': Curves.elasticIn,
    'elasticOut': Curves.elasticOut,
    'fastOutSlowIn': Curves.fastOutSlowIn,
  });
}

// Registers BottomNavigationBarType enum values (fixed, shifting) —
// used by BottomNavigationBar's `type:` arg.
void _registerBottomNavigationBarType(ConstantRegistry r) {
  r.registerAll('BottomNavigationBarType', <String, Object?>{
    for (final v in BottomNavigationBarType.values) v.name: v,
  });
}

// Registers CrossFadeState enum values (showFirst, showSecond) —
// used by AnimatedCrossFade's required `crossFadeState:` arg.
void _registerCrossFadeState(ConstantRegistry r) {
  r.registerAll('CrossFadeState', <String, Object?>{
    for (final v in CrossFadeState.values) v.name: v,
  });
}

// Registers Clip enum values (none, hardEdge, antiAlias,
// antiAliasWithSaveLayer) — used by ClipRRect / ClipOval builders'
// `clipBehavior:` arg.
void _registerClip(ConstantRegistry r) {
  r.registerAll('Clip', <String, Object?>{
    for (final v in Clip.values) v.name: v,
  });
}

// Registers DecorationPosition enum values (background, foreground) —
// used by the DecoratedBox builder's `position:` arg.
void _registerDecorationPosition(ConstantRegistry r) {
  r.registerAll('DecorationPosition', <String, Object?>{
    'background': DecorationPosition.background,
    'foreground': DecorationPosition.foreground,
  });
}

// Registers ListTileControlAffinity enum values (leading, trailing,
// platform) — used by CheckboxListTile / SwitchListTile / RadioListTile
// builders' `controlAffinity:` arg.
void _registerListTileControlAffinity(ConstantRegistry r) {
  r.registerAll('ListTileControlAffinity', <String, Object?>{
    'leading': ListTileControlAffinity.leading,
    'trailing': ListTileControlAffinity.trailing,
    'platform': ListTileControlAffinity.platform,
  });
}

// Registers NavigationRailLabelType enum values (none, selected, all) —
// used by NavigationRail's optional `labelType:` arg.
void _registerNavigationRailLabelType(ConstantRegistry r) {
  r.registerAll('NavigationRailLabelType', <String, Object?>{
    'none': NavigationRailLabelType.none,
    'selected': NavigationRailLabelType.selected,
    'all': NavigationRailLabelType.all,
  });
}

// Registers ConnectionState enum values (none, waiting, active, done);
// used by FutureBuilder / StreamBuilder builder closures when comparing
// `snapshot.connectionState` against a known state.
void _registerConnectionState(ConstantRegistry r) {
  r.registerAll('ConnectionState', <String, Object?>{
    for (final v in ConnectionState.values) v.name: v,
  });
}

// Registers Orientation enum values (portrait, landscape); delivered by
// the OrientationBuilder's builder closure.
void _registerOrientation(ConstantRegistry r) {
  r.registerAll('Orientation', <String, Object?>{
    for (final v in Orientation.values) v.name: v,
  });
}

// Registers SnackBarBehavior enum values (fixed, floating); consumed by
// SnackBar's `behavior:` argument.
void _registerSnackBarBehavior(ConstantRegistry r) {
  r.registerAll('SnackBarBehavior', <String, Object?>{
    for (final v in SnackBarBehavior.values) v.name: v,
  });
}

// Registers ThemeMode enum values (system, light, dark); used by source
// that wants to express a top-level theme selection.
void _registerThemeMode(ConstantRegistry r) {
  r.registerAll('ThemeMode', <String, Object?>{
    for (final v in ThemeMode.values) v.name: v,
  });
}

// Registers Brightness enum values (light, dark); consumed by ThemeData
// and ColorScheme.fromSeed's `brightness:` argument.
void _registerBrightness(ConstantRegistry r) {
  r.registerAll('Brightness', <String, Object?>{
    for (final v in Brightness.values) v.name: v,
  });
}

// Registers MaterialTapTargetSize enum values (padded, shrinkWrap);
// consumed by ThemeData's `materialTapTargetSize:` and several Material
// widgets that expose the same slot.
void _registerMaterialTapTargetSize(ConstantRegistry r) {
  r.registerAll('MaterialTapTargetSize', <String, Object?>{
    for (final v in MaterialTapTargetSize.values) v.name: v,
  });
}

// Registers AutovalidateMode enum values (disabled, always, onUnfocus,
// onUserInteraction); consumed by `Form` and `TextFormField` as the
// policy for when to revalidate fields automatically.
void _registerAutovalidateMode(ConstantRegistry r) {
  r.registerAll('AutovalidateMode', <String, Object?>{
    for (final v in AutovalidateMode.values) v.name: v,
  });
}

// Registers DismissDirection enum values (horizontal, vertical,
// endToStart, startToEnd, up, down, none); consumed by Dismissible's
// `direction:` argument.
void _registerDismissDirection(ConstantRegistry r) {
  r.registerAll('DismissDirection', <String, Object?>{
    for (final v in DismissDirection.values) v.name: v,
  });
}

// Registers StepperType enum values (vertical, horizontal); consumed
// by Stepper's `type:` argument.
void _registerStepperType(ConstantRegistry r) {
  r.registerAll('StepperType', <String, Object?>{
    for (final v in StepperType.values) v.name: v,
  });
}

// Registers StepState enum values (indexed, editing, complete,
// disabled, error); consumed by Step's `state:` argument.
void _registerStepState(ConstantRegistry r) {
  r.registerAll('StepState', <String, Object?>{
    for (final v in StepState.values) v.name: v,
  });
}

// Registers AnimationStatus enum values (dismissed, forward, reverse,
// completed); v1.9.0 addition for use alongside explicit-animation
// widgets (FadeTransition, SlideTransition, etc.) and the
// AnimationController method whitelist.
void _registerAnimationStatus(ConstantRegistry r) {
  r.registerAll('AnimationStatus', <String, Object?>{
    for (final v in AnimationStatus.values) v.name: v,
  });
}
