// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favorite_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$FavoriteMechState {
  List<Mech> get mechs => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $FavoriteMechStateCopyWith<FavoriteMechState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FavoriteMechStateCopyWith<$Res> {
  factory $FavoriteMechStateCopyWith(
          FavoriteMechState value, $Res Function(FavoriteMechState) then) =
      _$FavoriteMechStateCopyWithImpl<$Res, FavoriteMechState>;
  @useResult
  $Res call({List<Mech> mechs, bool isLoading});
}

/// @nodoc
class _$FavoriteMechStateCopyWithImpl<$Res, $Val extends FavoriteMechState>
    implements $FavoriteMechStateCopyWith<$Res> {
  _$FavoriteMechStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mechs = null,
    Object? isLoading = null,
  }) {
    return _then(_value.copyWith(
      mechs: null == mechs
          ? _value.mechs
          : mechs // ignore: cast_nullable_to_non_nullable
              as List<Mech>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_FavoriteMechStateCopyWith<$Res>
    implements $FavoriteMechStateCopyWith<$Res> {
  factory _$$_FavoriteMechStateCopyWith(_$_FavoriteMechState value,
          $Res Function(_$_FavoriteMechState) then) =
      __$$_FavoriteMechStateCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Mech> mechs, bool isLoading});
}

/// @nodoc
class __$$_FavoriteMechStateCopyWithImpl<$Res>
    extends _$FavoriteMechStateCopyWithImpl<$Res, _$_FavoriteMechState>
    implements _$$_FavoriteMechStateCopyWith<$Res> {
  __$$_FavoriteMechStateCopyWithImpl(
      _$_FavoriteMechState _value, $Res Function(_$_FavoriteMechState) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mechs = null,
    Object? isLoading = null,
  }) {
    return _then(_$_FavoriteMechState(
      mechs: null == mechs
          ? _value._mechs
          : mechs // ignore: cast_nullable_to_non_nullable
              as List<Mech>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$_FavoriteMechState extends _FavoriteMechState {
  const _$_FavoriteMechState(
      {final List<Mech> mechs = const [], this.isLoading = true})
      : _mechs = mechs,
        super._();

  final List<Mech> _mechs;
  @override
  @JsonKey()
  List<Mech> get mechs {
    if (_mechs is EqualUnmodifiableListView) return _mechs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_mechs);
  }

  @override
  @JsonKey()
  final bool isLoading;

  @override
  String toString() {
    return 'FavoriteMechState(mechs: $mechs, isLoading: $isLoading)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_FavoriteMechState &&
            const DeepCollectionEquality().equals(other._mechs, _mechs) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_mechs), isLoading);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_FavoriteMechStateCopyWith<_$_FavoriteMechState> get copyWith =>
      __$$_FavoriteMechStateCopyWithImpl<_$_FavoriteMechState>(
          this, _$identity);
}

abstract class _FavoriteMechState extends FavoriteMechState {
  const factory _FavoriteMechState(
      {final List<Mech> mechs, final bool isLoading}) = _$_FavoriteMechState;
  const _FavoriteMechState._() : super._();

  @override
  List<Mech> get mechs;
  @override
  bool get isLoading;
  @override
  @JsonKey(ignore: true)
  _$$_FavoriteMechStateCopyWith<_$_FavoriteMechState> get copyWith =>
      throw _privateConstructorUsedError;
}
