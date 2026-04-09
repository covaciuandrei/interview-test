// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../cubit/home/home_cubit.dart' as _i654;
import '../cubit/introductive/introductive_cubit.dart' as _i75;
import '../cubit/login/login_cubit.dart' as _i983;
import '../data/database/app_database.dart' as _i704;
import '../data/mappers/checkbox_list_note_mapper.dart' as _i1017;
import '../data/mappers/note_mapper.dart' as _i886;
import '../data/repository/checkbox_list_note_repository.dart' as _i645;
import '../data/repository/note_repository.dart' as _i948;
import 'app_router.dart' as _i313;

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(
    getIt,
    environment,
    environmentFilter,
  );
  gh.factory<_i75.IntroductiveCubit>(() => _i75.IntroductiveCubit());
  gh.factory<_i983.LoginCubit>(() => _i983.LoginCubit());
  gh.factory<_i1017.CheckboxListNoteMapper>(
      () => _i1017.CheckboxListNoteMapper());
  gh.factory<_i886.NoteMapper>(() => _i886.NoteMapper());
  gh.singleton<_i704.AppDatabase>(() => _i704.AppDatabase());
  gh.singleton<_i654.HomeCubit>(() => _i654.HomeCubit());
  gh.lazySingleton<_i313.AppRouter>(() => _i313.AppRouter());
  gh.factory<_i948.NoteRepository>(() => _i948.NoteRepository(
        gh<_i704.AppDatabase>(),
        gh<_i886.NoteMapper>(),
      ));
  gh.factory<_i645.CheckboxListNoteRepository>(
      () => _i645.CheckboxListNoteRepository(
            gh<_i704.AppDatabase>(),
            gh<_i1017.CheckboxListNoteMapper>(),
          ));
  return getIt;
}
