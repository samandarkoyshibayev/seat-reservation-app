// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'seat_reservation_page_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SeatReservationPageEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeatReservationPageEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SeatReservationPageEvent()';
}


}

/// @nodoc
class $SeatReservationPageEventCopyWith<$Res>  {
$SeatReservationPageEventCopyWith(SeatReservationPageEvent _, $Res Function(SeatReservationPageEvent) __);
}


/// Adds pattern-matching-related methods to [SeatReservationPageEvent].
extension SeatReservationPageEventPatterns on SeatReservationPageEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadSeats value)?  loadSeats,TResult Function( _ToggleSeat value)?  toggleSeat,TResult Function( _Confirm value)?  confirm,TResult Function( _UpdateSeats value)?  updateSeats,TResult Function( _ResetAll value)?  resetAll,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadSeats() when loadSeats != null:
return loadSeats(_that);case _ToggleSeat() when toggleSeat != null:
return toggleSeat(_that);case _Confirm() when confirm != null:
return confirm(_that);case _UpdateSeats() when updateSeats != null:
return updateSeats(_that);case _ResetAll() when resetAll != null:
return resetAll(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadSeats value)  loadSeats,required TResult Function( _ToggleSeat value)  toggleSeat,required TResult Function( _Confirm value)  confirm,required TResult Function( _UpdateSeats value)  updateSeats,required TResult Function( _ResetAll value)  resetAll,}){
final _that = this;
switch (_that) {
case _LoadSeats():
return loadSeats(_that);case _ToggleSeat():
return toggleSeat(_that);case _Confirm():
return confirm(_that);case _UpdateSeats():
return updateSeats(_that);case _ResetAll():
return resetAll(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadSeats value)?  loadSeats,TResult? Function( _ToggleSeat value)?  toggleSeat,TResult? Function( _Confirm value)?  confirm,TResult? Function( _UpdateSeats value)?  updateSeats,TResult? Function( _ResetAll value)?  resetAll,}){
final _that = this;
switch (_that) {
case _LoadSeats() when loadSeats != null:
return loadSeats(_that);case _ToggleSeat() when toggleSeat != null:
return toggleSeat(_that);case _Confirm() when confirm != null:
return confirm(_that);case _UpdateSeats() when updateSeats != null:
return updateSeats(_that);case _ResetAll() when resetAll != null:
return resetAll(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadSeats,TResult Function( String seatId)?  toggleSeat,TResult Function()?  confirm,TResult Function( List<SeatEntity> seats)?  updateSeats,TResult Function()?  resetAll,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadSeats() when loadSeats != null:
return loadSeats();case _ToggleSeat() when toggleSeat != null:
return toggleSeat(_that.seatId);case _Confirm() when confirm != null:
return confirm();case _UpdateSeats() when updateSeats != null:
return updateSeats(_that.seats);case _ResetAll() when resetAll != null:
return resetAll();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadSeats,required TResult Function( String seatId)  toggleSeat,required TResult Function()  confirm,required TResult Function( List<SeatEntity> seats)  updateSeats,required TResult Function()  resetAll,}) {final _that = this;
switch (_that) {
case _LoadSeats():
return loadSeats();case _ToggleSeat():
return toggleSeat(_that.seatId);case _Confirm():
return confirm();case _UpdateSeats():
return updateSeats(_that.seats);case _ResetAll():
return resetAll();case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadSeats,TResult? Function( String seatId)?  toggleSeat,TResult? Function()?  confirm,TResult? Function( List<SeatEntity> seats)?  updateSeats,TResult? Function()?  resetAll,}) {final _that = this;
switch (_that) {
case _LoadSeats() when loadSeats != null:
return loadSeats();case _ToggleSeat() when toggleSeat != null:
return toggleSeat(_that.seatId);case _Confirm() when confirm != null:
return confirm();case _UpdateSeats() when updateSeats != null:
return updateSeats(_that.seats);case _ResetAll() when resetAll != null:
return resetAll();case _:
  return null;

}
}

}

/// @nodoc


class _LoadSeats implements SeatReservationPageEvent {
  const _LoadSeats();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadSeats);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SeatReservationPageEvent.loadSeats()';
}


}




/// @nodoc


class _ToggleSeat implements SeatReservationPageEvent {
  const _ToggleSeat(this.seatId);
  

 final  String seatId;

/// Create a copy of SeatReservationPageEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToggleSeatCopyWith<_ToggleSeat> get copyWith => __$ToggleSeatCopyWithImpl<_ToggleSeat>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleSeat&&(identical(other.seatId, seatId) || other.seatId == seatId));
}


@override
int get hashCode => Object.hash(runtimeType,seatId);

@override
String toString() {
  return 'SeatReservationPageEvent.toggleSeat(seatId: $seatId)';
}


}

/// @nodoc
abstract mixin class _$ToggleSeatCopyWith<$Res> implements $SeatReservationPageEventCopyWith<$Res> {
  factory _$ToggleSeatCopyWith(_ToggleSeat value, $Res Function(_ToggleSeat) _then) = __$ToggleSeatCopyWithImpl;
@useResult
$Res call({
 String seatId
});




}
/// @nodoc
class __$ToggleSeatCopyWithImpl<$Res>
    implements _$ToggleSeatCopyWith<$Res> {
  __$ToggleSeatCopyWithImpl(this._self, this._then);

  final _ToggleSeat _self;
  final $Res Function(_ToggleSeat) _then;

/// Create a copy of SeatReservationPageEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? seatId = null,}) {
  return _then(_ToggleSeat(
null == seatId ? _self.seatId : seatId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Confirm implements SeatReservationPageEvent {
  const _Confirm();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Confirm);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SeatReservationPageEvent.confirm()';
}


}




/// @nodoc


class _UpdateSeats implements SeatReservationPageEvent {
  const _UpdateSeats(final  List<SeatEntity> seats): _seats = seats;
  

 final  List<SeatEntity> _seats;
 List<SeatEntity> get seats {
  if (_seats is EqualUnmodifiableListView) return _seats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_seats);
}


/// Create a copy of SeatReservationPageEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateSeatsCopyWith<_UpdateSeats> get copyWith => __$UpdateSeatsCopyWithImpl<_UpdateSeats>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateSeats&&const DeepCollectionEquality().equals(other._seats, _seats));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_seats));

@override
String toString() {
  return 'SeatReservationPageEvent.updateSeats(seats: $seats)';
}


}

/// @nodoc
abstract mixin class _$UpdateSeatsCopyWith<$Res> implements $SeatReservationPageEventCopyWith<$Res> {
  factory _$UpdateSeatsCopyWith(_UpdateSeats value, $Res Function(_UpdateSeats) _then) = __$UpdateSeatsCopyWithImpl;
@useResult
$Res call({
 List<SeatEntity> seats
});




}
/// @nodoc
class __$UpdateSeatsCopyWithImpl<$Res>
    implements _$UpdateSeatsCopyWith<$Res> {
  __$UpdateSeatsCopyWithImpl(this._self, this._then);

  final _UpdateSeats _self;
  final $Res Function(_UpdateSeats) _then;

/// Create a copy of SeatReservationPageEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? seats = null,}) {
  return _then(_UpdateSeats(
null == seats ? _self._seats : seats // ignore: cast_nullable_to_non_nullable
as List<SeatEntity>,
  ));
}


}

/// @nodoc


class _ResetAll implements SeatReservationPageEvent {
  const _ResetAll();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetAll);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SeatReservationPageEvent.resetAll()';
}


}




// dart format on
