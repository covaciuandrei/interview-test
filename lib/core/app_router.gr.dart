// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i5;
import 'package:flutter_starting_template/presentation/pages/home/home_page.dart'
    as _i1;
import 'package:flutter_starting_template/presentation/pages/introductive/introductive_page.dart'
    as _i2;
import 'package:flutter_starting_template/presentation/pages/login/login_page.dart'
    as _i3;
import 'package:flutter_starting_template/presentation/pages/shell/shell_page.dart'
    as _i4;

/// generated route for
/// [_i1.HomePage]
class HomeRoute extends _i5.PageRouteInfo<void> {
  const HomeRoute({List<_i5.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return _i5.WrappedRoute(child: const _i1.HomePage());
    },
  );
}

/// generated route for
/// [_i2.IntroductivePage]
class IntroductiveRoute extends _i5.PageRouteInfo<void> {
  const IntroductiveRoute({List<_i5.PageRouteInfo>? children})
    : super(IntroductiveRoute.name, initialChildren: children);

  static const String name = 'IntroductiveRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return _i5.WrappedRoute(child: const _i2.IntroductivePage());
    },
  );
}

/// generated route for
/// [_i3.LoginPage]
class LoginRoute extends _i5.PageRouteInfo<void> {
  const LoginRoute({List<_i5.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return _i5.WrappedRoute(child: const _i3.LoginPage());
    },
  );
}

/// generated route for
/// [_i4.ShellPage]
class ShellRoute extends _i5.PageRouteInfo<void> {
  const ShellRoute({List<_i5.PageRouteInfo>? children})
    : super(ShellRoute.name, initialChildren: children);

  static const String name = 'ShellRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i4.ShellPage();
    },
  );
}
