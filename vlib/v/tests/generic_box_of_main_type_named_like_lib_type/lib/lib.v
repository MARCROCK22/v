module lib

pub struct Ban {
pub:
	reason string
}

pub struct Kick {
pub:
	reason string
}

pub type Label = Ban

pub interface Invoker {
	invoke() string
}

pub interface Any {}

pub struct Bound[T] {
pub:
	proto T
}

pub fn (b Bound[T]) invoke() string {
	return 'invoked'
}

pub struct Registry {
pub mut:
	all []Invoker
}

pub fn (mut r Registry) add[T](proto T) {
	r.all << Invoker(Bound[T]{
		proto: proto
	})
}

pub fn wrap[T](proto T) Invoker {
	return Bound[T]{
		proto: proto
	}
}

pub fn is_bound[T](i Invoker) bool {
	return i is Bound[T]
}

// tests returns how `is`, `!is`, a smartcast and `match` see a fresh box.
pub fn tests[T](proto T) string {
	i := Invoker(Bound[T]{
		proto: proto
	})
	smartcast := if i is Bound[T] { i.invoke() } else { 'not bound' }
	matched := match i {
		Bound[T] { 'match' }
		else { 'no match' }
	}
	return '${i is Bound[T]} ${i !is Bound[T]} ${smartcast} ${matched}'
}

pub fn unwrap[T](i Invoker) T {
	return (i as Bound[T]).proto
}

pub fn through_any[T](value T) T {
	a := Any(value)
	if a is T {
		return *a
	}
	return value
}

pub fn cast_any[T](value T) T {
	a := Any(value)
	return a as T
}

pub fn has_lib_ban(i Invoker) bool {
	return i is Bound[Ban]
}

pub fn generic_has_lib_ban[T](i Invoker, _ T) bool {
	return i is Bound[Ban]
}

pub fn match_lib_ban(i Invoker) string {
	return match i {
		Bound[Ban] { i.proto.reason }
		else { 'other' }
	}
}
