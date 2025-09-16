// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sof_users_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$SofUsersState<T> {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() sofUsersLoading,
    required TResult Function() sofUsersLoadingMore,
    required TResult Function(T data) sofUsersSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sofUsersError,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? sofUsersLoading,
    TResult? Function()? sofUsersLoadingMore,
    TResult? Function(T data)? sofUsersSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sofUsersError,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? sofUsersLoading,
    TResult Function()? sofUsersLoadingMore,
    TResult Function(T data)? sofUsersSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sofUsersError,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial<T> value) initial,
    required TResult Function(SofUsersLoading<T> value) sofUsersLoading,
    required TResult Function(SofUsersLoadingMore<T> value) sofUsersLoadingMore,
    required TResult Function(SofUsersSuccess<T> value) sofUsersSuccess,
    required TResult Function(SofUsersError<T> value) sofUsersError,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial<T> value)? initial,
    TResult? Function(SofUsersLoading<T> value)? sofUsersLoading,
    TResult? Function(SofUsersLoadingMore<T> value)? sofUsersLoadingMore,
    TResult? Function(SofUsersSuccess<T> value)? sofUsersSuccess,
    TResult? Function(SofUsersError<T> value)? sofUsersError,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial<T> value)? initial,
    TResult Function(SofUsersLoading<T> value)? sofUsersLoading,
    TResult Function(SofUsersLoadingMore<T> value)? sofUsersLoadingMore,
    TResult Function(SofUsersSuccess<T> value)? sofUsersSuccess,
    TResult Function(SofUsersError<T> value)? sofUsersError,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SofUsersStateCopyWith<T, $Res> {
  factory $SofUsersStateCopyWith(
    SofUsersState<T> value,
    $Res Function(SofUsersState<T>) then,
  ) = _$SofUsersStateCopyWithImpl<T, $Res, SofUsersState<T>>;
}

/// @nodoc
class _$SofUsersStateCopyWithImpl<T, $Res, $Val extends SofUsersState<T>>
    implements $SofUsersStateCopyWith<T, $Res> {
  _$SofUsersStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SofUsersState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitialImplCopyWith<T, $Res> {
  factory _$$InitialImplCopyWith(
    _$InitialImpl<T> value,
    $Res Function(_$InitialImpl<T>) then,
  ) = __$$InitialImplCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<T, $Res>
    extends _$SofUsersStateCopyWithImpl<T, $Res, _$InitialImpl<T>>
    implements _$$InitialImplCopyWith<T, $Res> {
  __$$InitialImplCopyWithImpl(
    _$InitialImpl<T> _value,
    $Res Function(_$InitialImpl<T>) _then,
  ) : super(_value, _then);

  /// Create a copy of SofUsersState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl<T> implements _Initial<T> {
  const _$InitialImpl();

  @override
  String toString() {
    return 'SofUsersState<$T>.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() sofUsersLoading,
    required TResult Function() sofUsersLoadingMore,
    required TResult Function(T data) sofUsersSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sofUsersError,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? sofUsersLoading,
    TResult? Function()? sofUsersLoadingMore,
    TResult? Function(T data)? sofUsersSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sofUsersError,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? sofUsersLoading,
    TResult Function()? sofUsersLoadingMore,
    TResult Function(T data)? sofUsersSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sofUsersError,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial<T> value) initial,
    required TResult Function(SofUsersLoading<T> value) sofUsersLoading,
    required TResult Function(SofUsersLoadingMore<T> value) sofUsersLoadingMore,
    required TResult Function(SofUsersSuccess<T> value) sofUsersSuccess,
    required TResult Function(SofUsersError<T> value) sofUsersError,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial<T> value)? initial,
    TResult? Function(SofUsersLoading<T> value)? sofUsersLoading,
    TResult? Function(SofUsersLoadingMore<T> value)? sofUsersLoadingMore,
    TResult? Function(SofUsersSuccess<T> value)? sofUsersSuccess,
    TResult? Function(SofUsersError<T> value)? sofUsersError,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial<T> value)? initial,
    TResult Function(SofUsersLoading<T> value)? sofUsersLoading,
    TResult Function(SofUsersLoadingMore<T> value)? sofUsersLoadingMore,
    TResult Function(SofUsersSuccess<T> value)? sofUsersSuccess,
    TResult Function(SofUsersError<T> value)? sofUsersError,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial<T> implements SofUsersState<T> {
  const factory _Initial() = _$InitialImpl<T>;
}

/// @nodoc
abstract class _$$SofUsersLoadingImplCopyWith<T, $Res> {
  factory _$$SofUsersLoadingImplCopyWith(
    _$SofUsersLoadingImpl<T> value,
    $Res Function(_$SofUsersLoadingImpl<T>) then,
  ) = __$$SofUsersLoadingImplCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$SofUsersLoadingImplCopyWithImpl<T, $Res>
    extends _$SofUsersStateCopyWithImpl<T, $Res, _$SofUsersLoadingImpl<T>>
    implements _$$SofUsersLoadingImplCopyWith<T, $Res> {
  __$$SofUsersLoadingImplCopyWithImpl(
    _$SofUsersLoadingImpl<T> _value,
    $Res Function(_$SofUsersLoadingImpl<T>) _then,
  ) : super(_value, _then);

  /// Create a copy of SofUsersState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SofUsersLoadingImpl<T> implements SofUsersLoading<T> {
  const _$SofUsersLoadingImpl();

  @override
  String toString() {
    return 'SofUsersState<$T>.sofUsersLoading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SofUsersLoadingImpl<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() sofUsersLoading,
    required TResult Function() sofUsersLoadingMore,
    required TResult Function(T data) sofUsersSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sofUsersError,
  }) {
    return sofUsersLoading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? sofUsersLoading,
    TResult? Function()? sofUsersLoadingMore,
    TResult? Function(T data)? sofUsersSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sofUsersError,
  }) {
    return sofUsersLoading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? sofUsersLoading,
    TResult Function()? sofUsersLoadingMore,
    TResult Function(T data)? sofUsersSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sofUsersError,
    required TResult orElse(),
  }) {
    if (sofUsersLoading != null) {
      return sofUsersLoading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial<T> value) initial,
    required TResult Function(SofUsersLoading<T> value) sofUsersLoading,
    required TResult Function(SofUsersLoadingMore<T> value) sofUsersLoadingMore,
    required TResult Function(SofUsersSuccess<T> value) sofUsersSuccess,
    required TResult Function(SofUsersError<T> value) sofUsersError,
  }) {
    return sofUsersLoading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial<T> value)? initial,
    TResult? Function(SofUsersLoading<T> value)? sofUsersLoading,
    TResult? Function(SofUsersLoadingMore<T> value)? sofUsersLoadingMore,
    TResult? Function(SofUsersSuccess<T> value)? sofUsersSuccess,
    TResult? Function(SofUsersError<T> value)? sofUsersError,
  }) {
    return sofUsersLoading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial<T> value)? initial,
    TResult Function(SofUsersLoading<T> value)? sofUsersLoading,
    TResult Function(SofUsersLoadingMore<T> value)? sofUsersLoadingMore,
    TResult Function(SofUsersSuccess<T> value)? sofUsersSuccess,
    TResult Function(SofUsersError<T> value)? sofUsersError,
    required TResult orElse(),
  }) {
    if (sofUsersLoading != null) {
      return sofUsersLoading(this);
    }
    return orElse();
  }
}

abstract class SofUsersLoading<T> implements SofUsersState<T> {
  const factory SofUsersLoading() = _$SofUsersLoadingImpl<T>;
}

/// @nodoc
abstract class _$$SofUsersLoadingMoreImplCopyWith<T, $Res> {
  factory _$$SofUsersLoadingMoreImplCopyWith(
    _$SofUsersLoadingMoreImpl<T> value,
    $Res Function(_$SofUsersLoadingMoreImpl<T>) then,
  ) = __$$SofUsersLoadingMoreImplCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$SofUsersLoadingMoreImplCopyWithImpl<T, $Res>
    extends _$SofUsersStateCopyWithImpl<T, $Res, _$SofUsersLoadingMoreImpl<T>>
    implements _$$SofUsersLoadingMoreImplCopyWith<T, $Res> {
  __$$SofUsersLoadingMoreImplCopyWithImpl(
    _$SofUsersLoadingMoreImpl<T> _value,
    $Res Function(_$SofUsersLoadingMoreImpl<T>) _then,
  ) : super(_value, _then);

  /// Create a copy of SofUsersState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SofUsersLoadingMoreImpl<T> implements SofUsersLoadingMore<T> {
  const _$SofUsersLoadingMoreImpl();

  @override
  String toString() {
    return 'SofUsersState<$T>.sofUsersLoadingMore()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SofUsersLoadingMoreImpl<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() sofUsersLoading,
    required TResult Function() sofUsersLoadingMore,
    required TResult Function(T data) sofUsersSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sofUsersError,
  }) {
    return sofUsersLoadingMore();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? sofUsersLoading,
    TResult? Function()? sofUsersLoadingMore,
    TResult? Function(T data)? sofUsersSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sofUsersError,
  }) {
    return sofUsersLoadingMore?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? sofUsersLoading,
    TResult Function()? sofUsersLoadingMore,
    TResult Function(T data)? sofUsersSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sofUsersError,
    required TResult orElse(),
  }) {
    if (sofUsersLoadingMore != null) {
      return sofUsersLoadingMore();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial<T> value) initial,
    required TResult Function(SofUsersLoading<T> value) sofUsersLoading,
    required TResult Function(SofUsersLoadingMore<T> value) sofUsersLoadingMore,
    required TResult Function(SofUsersSuccess<T> value) sofUsersSuccess,
    required TResult Function(SofUsersError<T> value) sofUsersError,
  }) {
    return sofUsersLoadingMore(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial<T> value)? initial,
    TResult? Function(SofUsersLoading<T> value)? sofUsersLoading,
    TResult? Function(SofUsersLoadingMore<T> value)? sofUsersLoadingMore,
    TResult? Function(SofUsersSuccess<T> value)? sofUsersSuccess,
    TResult? Function(SofUsersError<T> value)? sofUsersError,
  }) {
    return sofUsersLoadingMore?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial<T> value)? initial,
    TResult Function(SofUsersLoading<T> value)? sofUsersLoading,
    TResult Function(SofUsersLoadingMore<T> value)? sofUsersLoadingMore,
    TResult Function(SofUsersSuccess<T> value)? sofUsersSuccess,
    TResult Function(SofUsersError<T> value)? sofUsersError,
    required TResult orElse(),
  }) {
    if (sofUsersLoadingMore != null) {
      return sofUsersLoadingMore(this);
    }
    return orElse();
  }
}

abstract class SofUsersLoadingMore<T> implements SofUsersState<T> {
  const factory SofUsersLoadingMore() = _$SofUsersLoadingMoreImpl<T>;
}

/// @nodoc
abstract class _$$SofUsersSuccessImplCopyWith<T, $Res> {
  factory _$$SofUsersSuccessImplCopyWith(
    _$SofUsersSuccessImpl<T> value,
    $Res Function(_$SofUsersSuccessImpl<T>) then,
  ) = __$$SofUsersSuccessImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({T data});
}

/// @nodoc
class __$$SofUsersSuccessImplCopyWithImpl<T, $Res>
    extends _$SofUsersStateCopyWithImpl<T, $Res, _$SofUsersSuccessImpl<T>>
    implements _$$SofUsersSuccessImplCopyWith<T, $Res> {
  __$$SofUsersSuccessImplCopyWithImpl(
    _$SofUsersSuccessImpl<T> _value,
    $Res Function(_$SofUsersSuccessImpl<T>) _then,
  ) : super(_value, _then);

  /// Create a copy of SofUsersState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? data = freezed}) {
    return _then(
      _$SofUsersSuccessImpl<T>(
        freezed == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                as T,
      ),
    );
  }
}

/// @nodoc

class _$SofUsersSuccessImpl<T> implements SofUsersSuccess<T> {
  const _$SofUsersSuccessImpl(this.data);

  @override
  final T data;

  @override
  String toString() {
    return 'SofUsersState<$T>.sofUsersSuccess(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SofUsersSuccessImpl<T> &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(data));

  /// Create a copy of SofUsersState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SofUsersSuccessImplCopyWith<T, _$SofUsersSuccessImpl<T>> get copyWith =>
      __$$SofUsersSuccessImplCopyWithImpl<T, _$SofUsersSuccessImpl<T>>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() sofUsersLoading,
    required TResult Function() sofUsersLoadingMore,
    required TResult Function(T data) sofUsersSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sofUsersError,
  }) {
    return sofUsersSuccess(data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? sofUsersLoading,
    TResult? Function()? sofUsersLoadingMore,
    TResult? Function(T data)? sofUsersSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sofUsersError,
  }) {
    return sofUsersSuccess?.call(data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? sofUsersLoading,
    TResult Function()? sofUsersLoadingMore,
    TResult Function(T data)? sofUsersSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sofUsersError,
    required TResult orElse(),
  }) {
    if (sofUsersSuccess != null) {
      return sofUsersSuccess(data);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial<T> value) initial,
    required TResult Function(SofUsersLoading<T> value) sofUsersLoading,
    required TResult Function(SofUsersLoadingMore<T> value) sofUsersLoadingMore,
    required TResult Function(SofUsersSuccess<T> value) sofUsersSuccess,
    required TResult Function(SofUsersError<T> value) sofUsersError,
  }) {
    return sofUsersSuccess(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial<T> value)? initial,
    TResult? Function(SofUsersLoading<T> value)? sofUsersLoading,
    TResult? Function(SofUsersLoadingMore<T> value)? sofUsersLoadingMore,
    TResult? Function(SofUsersSuccess<T> value)? sofUsersSuccess,
    TResult? Function(SofUsersError<T> value)? sofUsersError,
  }) {
    return sofUsersSuccess?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial<T> value)? initial,
    TResult Function(SofUsersLoading<T> value)? sofUsersLoading,
    TResult Function(SofUsersLoadingMore<T> value)? sofUsersLoadingMore,
    TResult Function(SofUsersSuccess<T> value)? sofUsersSuccess,
    TResult Function(SofUsersError<T> value)? sofUsersError,
    required TResult orElse(),
  }) {
    if (sofUsersSuccess != null) {
      return sofUsersSuccess(this);
    }
    return orElse();
  }
}

abstract class SofUsersSuccess<T> implements SofUsersState<T> {
  const factory SofUsersSuccess(final T data) = _$SofUsersSuccessImpl<T>;

  T get data;

  /// Create a copy of SofUsersState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SofUsersSuccessImplCopyWith<T, _$SofUsersSuccessImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SofUsersErrorImplCopyWith<T, $Res> {
  factory _$$SofUsersErrorImplCopyWith(
    _$SofUsersErrorImpl<T> value,
    $Res Function(_$SofUsersErrorImpl<T>) then,
  ) = __$$SofUsersErrorImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({ApiErrorModel apiErrorModel});
}

/// @nodoc
class __$$SofUsersErrorImplCopyWithImpl<T, $Res>
    extends _$SofUsersStateCopyWithImpl<T, $Res, _$SofUsersErrorImpl<T>>
    implements _$$SofUsersErrorImplCopyWith<T, $Res> {
  __$$SofUsersErrorImplCopyWithImpl(
    _$SofUsersErrorImpl<T> _value,
    $Res Function(_$SofUsersErrorImpl<T>) _then,
  ) : super(_value, _then);

  /// Create a copy of SofUsersState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? apiErrorModel = null}) {
    return _then(
      _$SofUsersErrorImpl<T>(
        null == apiErrorModel
            ? _value.apiErrorModel
            : apiErrorModel // ignore: cast_nullable_to_non_nullable
                as ApiErrorModel,
      ),
    );
  }
}

/// @nodoc

class _$SofUsersErrorImpl<T> implements SofUsersError<T> {
  const _$SofUsersErrorImpl(this.apiErrorModel);

  @override
  final ApiErrorModel apiErrorModel;

  @override
  String toString() {
    return 'SofUsersState<$T>.sofUsersError(apiErrorModel: $apiErrorModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SofUsersErrorImpl<T> &&
            (identical(other.apiErrorModel, apiErrorModel) ||
                other.apiErrorModel == apiErrorModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, apiErrorModel);

  /// Create a copy of SofUsersState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SofUsersErrorImplCopyWith<T, _$SofUsersErrorImpl<T>> get copyWith =>
      __$$SofUsersErrorImplCopyWithImpl<T, _$SofUsersErrorImpl<T>>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() sofUsersLoading,
    required TResult Function() sofUsersLoadingMore,
    required TResult Function(T data) sofUsersSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sofUsersError,
  }) {
    return sofUsersError(apiErrorModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? sofUsersLoading,
    TResult? Function()? sofUsersLoadingMore,
    TResult? Function(T data)? sofUsersSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sofUsersError,
  }) {
    return sofUsersError?.call(apiErrorModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? sofUsersLoading,
    TResult Function()? sofUsersLoadingMore,
    TResult Function(T data)? sofUsersSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sofUsersError,
    required TResult orElse(),
  }) {
    if (sofUsersError != null) {
      return sofUsersError(apiErrorModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial<T> value) initial,
    required TResult Function(SofUsersLoading<T> value) sofUsersLoading,
    required TResult Function(SofUsersLoadingMore<T> value) sofUsersLoadingMore,
    required TResult Function(SofUsersSuccess<T> value) sofUsersSuccess,
    required TResult Function(SofUsersError<T> value) sofUsersError,
  }) {
    return sofUsersError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial<T> value)? initial,
    TResult? Function(SofUsersLoading<T> value)? sofUsersLoading,
    TResult? Function(SofUsersLoadingMore<T> value)? sofUsersLoadingMore,
    TResult? Function(SofUsersSuccess<T> value)? sofUsersSuccess,
    TResult? Function(SofUsersError<T> value)? sofUsersError,
  }) {
    return sofUsersError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial<T> value)? initial,
    TResult Function(SofUsersLoading<T> value)? sofUsersLoading,
    TResult Function(SofUsersLoadingMore<T> value)? sofUsersLoadingMore,
    TResult Function(SofUsersSuccess<T> value)? sofUsersSuccess,
    TResult Function(SofUsersError<T> value)? sofUsersError,
    required TResult orElse(),
  }) {
    if (sofUsersError != null) {
      return sofUsersError(this);
    }
    return orElse();
  }
}

abstract class SofUsersError<T> implements SofUsersState<T> {
  const factory SofUsersError(final ApiErrorModel apiErrorModel) =
      _$SofUsersErrorImpl<T>;

  ApiErrorModel get apiErrorModel;

  /// Create a copy of SofUsersState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SofUsersErrorImplCopyWith<T, _$SofUsersErrorImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}
