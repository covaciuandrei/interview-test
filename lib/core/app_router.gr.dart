// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i6;
import 'package:flutter/material.dart' as _i7;
import 'package:flutter_starting_template/data/models/home_note_item.dart'
    as _i8;
import 'package:flutter_starting_template/presentation/pages/edit_note/edit_note_page.dart'
    as _i1;
import 'package:flutter_starting_template/presentation/pages/home/home_page.dart'
    as _i2;
import 'package:flutter_starting_template/presentation/pages/introductive/introductive_page.dart'
    as _i3;
import 'package:flutter_starting_template/presentation/pages/login/login_page.dart'
    as _i4;
import 'package:flutter_starting_template/presentation/pages/shell/shell_page.dart'
    as _i5;

/// generated route for
/// [_i1.EditNotePage]
class EditNoteRoute extends _i6.PageRouteInfo<EditNoteRouteArgs> {
  EditNoteRoute({
    _i7.Key? key,
    _i8.HomeNoteItem? item,
    List<_i6.PageRouteInfo>? children,
  }) : super(
         EditNoteRoute.name,
         args: EditNoteRouteArgs(key: key, item: item),
         initialChildren: children,
       );

  static const String name = 'EditNoteRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EditNoteRouteArgs>(
        orElse: () => const EditNoteRouteArgs(),
      );
      return _i1.EditNotePage(key: args.key, item: args.item);
    },
  );
}

class EditNoteRouteArgs {
  const EditNoteRouteArgs({this.key, this.item});

  final _i7.Key? key;

  final _i8.HomeNoteItem? item;

  @override
  String toString() {
    return 'EditNoteRouteArgs{key: $key, item: $item}';
  }
}

/// generated route for
/// [_i2.HomePage]
class HomeRoute extends _i6.PageRouteInfo<void> {
  const HomeRoute({List<_i6.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return _i6.WrappedRoute(child: const _i2.HomePage());
    },
  );
}

/// generated route for
/// [_i3.IntroductivePage]
class IntroductiveRoute extends _i6.PageRouteInfo<void> {
  const IntroductiveRoute({List<_i6.PageRouteInfo>? children})
    : super(IntroductiveRoute.name, initialChildren: children);

  static const String name = 'IntroductiveRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return _i6.WrappedRoute(child: const _i3.IntroductivePage());
    },
  );
}

/// generated route for
/// [_i4.LoginPage]
class LoginRoute extends _i6.PageRouteInfo<void> {
  const LoginRoute({List<_i6.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return _i6.WrappedRoute(child: const _i4.LoginPage());
    },
  );
}

/// generated route for
/// [_i5.ShellPage]
class ShellRoute extends _i6.PageRouteInfo<void> {
  const ShellRoute({List<_i6.PageRouteInfo>? children})
    : super(ShellRoute.name, initialChildren: children);

  static const String name = 'ShellRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i5.ShellPage();
    },
  );
}
