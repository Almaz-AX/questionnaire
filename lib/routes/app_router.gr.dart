// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i12;
import 'package:flutter/material.dart' as _i13;
import 'package:questionnaire/features/all_questions/screens/all_questions_screen.dart'
    as _i1;
import 'package:questionnaire/features/all_questions/screens/all_questions_screen_wrapper.dart'
    as _i2;
import 'package:questionnaire/features/auth/auth_screen/auth_screen.dart'
    as _i3;
import 'package:questionnaire/features/create_question/screens/create_question_screen.dart'
    as _i4;
import 'package:questionnaire/features/create_question/screens/create_question_screen_wrapper.dart'
    as _i5;
import 'package:questionnaire/features/departament_questions/screens/departament_questions_screen.dart'
    as _i6;
import 'package:questionnaire/features/departament_questions/screens/departament_questions_screen_wrapper.dart'
    as _i7;
import 'package:questionnaire/features/detail/detail_screen/detail_screen.dart'
    deferred as _i8;
import 'package:questionnaire/features/main/main_screen.dart' as _i9;
import 'package:questionnaire/features/my_questions/screens/my_question_screen_wrapper.dart'
    as _i10;
import 'package:questionnaire/features/my_questions/screens/my_questions_screen.dart'
    as _i11;

/// generated route for
/// [_i1.AllQuestionsScreen]
class AllQuestionsRoute extends _i12.PageRouteInfo<void> {
  const AllQuestionsRoute({List<_i12.PageRouteInfo>? children})
    : super(AllQuestionsRoute.name, initialChildren: children);

  static const String name = 'AllQuestionsRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i1.AllQuestionsScreen();
    },
  );
}

/// generated route for
/// [_i2.AllQuestionsScreenWrapper]
class AllQuestionsRouteWrapper extends _i12.PageRouteInfo<void> {
  const AllQuestionsRouteWrapper({List<_i12.PageRouteInfo>? children})
    : super(AllQuestionsRouteWrapper.name, initialChildren: children);

  static const String name = 'AllQuestionsRouteWrapper';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return _i12.WrappedRoute(child: const _i2.AllQuestionsScreenWrapper());
    },
  );
}

/// generated route for
/// [_i3.AuthScreen]
class AuthRoute extends _i12.PageRouteInfo<void> {
  const AuthRoute({List<_i12.PageRouteInfo>? children})
    : super(AuthRoute.name, initialChildren: children);

  static const String name = 'AuthRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i3.AuthScreen();
    },
  );
}

/// generated route for
/// [_i4.CreateQuestionScreen]
class CreateQuestionRoute extends _i12.PageRouteInfo<void> {
  const CreateQuestionRoute({List<_i12.PageRouteInfo>? children})
    : super(CreateQuestionRoute.name, initialChildren: children);

  static const String name = 'CreateQuestionRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i4.CreateQuestionScreen();
    },
  );
}

/// generated route for
/// [_i5.CreateQuestionScreenWrapper]
class CreateQuestionRouteWrapper extends _i12.PageRouteInfo<void> {
  const CreateQuestionRouteWrapper({List<_i12.PageRouteInfo>? children})
    : super(CreateQuestionRouteWrapper.name, initialChildren: children);

  static const String name = 'CreateQuestionRouteWrapper';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return _i12.WrappedRoute(child: const _i5.CreateQuestionScreenWrapper());
    },
  );
}

/// generated route for
/// [_i6.DepartamentQuestionsScreen]
class DepartamentQuestionsRoute extends _i12.PageRouteInfo<void> {
  const DepartamentQuestionsRoute({List<_i12.PageRouteInfo>? children})
    : super(DepartamentQuestionsRoute.name, initialChildren: children);

  static const String name = 'DepartamentQuestionsRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i6.DepartamentQuestionsScreen();
    },
  );
}

/// generated route for
/// [_i7.DepartamentQuestionsScreenWrapper]
class DepartamentQuestionsRouteWrapper extends _i12.PageRouteInfo<void> {
  const DepartamentQuestionsRouteWrapper({List<_i12.PageRouteInfo>? children})
    : super(DepartamentQuestionsRouteWrapper.name, initialChildren: children);

  static const String name = 'DepartamentQuestionsRouteWrapper';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return _i12.WrappedRoute(
        child: const _i7.DepartamentQuestionsScreenWrapper(),
      );
    },
  );
}

/// generated route for
/// [_i8.DetailScreen]
class DetailRoute extends _i12.PageRouteInfo<DetailRouteArgs> {
  DetailRoute({
    _i13.Key? key,
    required int questionId,
    List<_i12.PageRouteInfo>? children,
  }) : super(
         DetailRoute.name,
         args: DetailRouteArgs(key: key, questionId: questionId),
         rawPathParams: {'questionId': questionId},
         initialChildren: children,
       );

  static const String name = 'DetailRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<DetailRouteArgs>(
        orElse:
            () => DetailRouteArgs(questionId: pathParams.getInt('questionId')),
      );
      return _i12.DeferredWidget(
        _i8.loadLibrary,
        () => _i12.WrappedRoute(
          child: _i8.DetailScreen(key: args.key, questionId: args.questionId),
        ),
      );
    },
  );
}

class DetailRouteArgs {
  const DetailRouteArgs({this.key, required this.questionId});

  final _i13.Key? key;

  final int questionId;

  @override
  String toString() {
    return 'DetailRouteArgs{key: $key, questionId: $questionId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DetailRouteArgs) return false;
    return key == other.key && questionId == other.questionId;
  }

  @override
  int get hashCode => key.hashCode ^ questionId.hashCode;
}

/// generated route for
/// [_i9.MainScreen]
class MainRoute extends _i12.PageRouteInfo<void> {
  const MainRoute({List<_i12.PageRouteInfo>? children})
    : super(MainRoute.name, initialChildren: children);

  static const String name = 'MainRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i9.MainScreen();
    },
  );
}

/// generated route for
/// [_i10.MyQuestionScreenWrapper]
class MyQuestionRouteWrapper extends _i12.PageRouteInfo<void> {
  const MyQuestionRouteWrapper({List<_i12.PageRouteInfo>? children})
    : super(MyQuestionRouteWrapper.name, initialChildren: children);

  static const String name = 'MyQuestionRouteWrapper';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return _i12.WrappedRoute(child: const _i10.MyQuestionScreenWrapper());
    },
  );
}

/// generated route for
/// [_i11.MyQuestionsScreen]
class MyQuestionsRoute extends _i12.PageRouteInfo<void> {
  const MyQuestionsRoute({List<_i12.PageRouteInfo>? children})
    : super(MyQuestionsRoute.name, initialChildren: children);

  static const String name = 'MyQuestionsRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i11.MyQuestionsScreen();
    },
  );
}
