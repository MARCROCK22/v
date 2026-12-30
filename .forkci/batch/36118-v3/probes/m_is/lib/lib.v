module lib

pub struct Ban {
pub:
	reason string
}

pub struct Kick {
pub:
	reason string
}

pub interface Invoker {
	invoke() string
}

pub struct Bound[T] {
pub:
	proto T
}

pub fn (b Bound[T]) invoke() string {
	return 'invoked'
}

pub fn box[T](proto T) string {
	i := Invoker(Bound[T]{
		proto: proto
	})
	m := match i {
		Bound[T] { 'm' }
		else { '-' }
	}
	n := if i !is Bound[T] { 'n' } else { '-' }
	s := if i is Bound[T] { i.invoke() } else { '-' }
	l := if i is Bound[Ban] { 'L' } else { '-' }
	return '${i is Bound[T]} ${m} ${n} ${s} ${l}'
}

pub fn box_as[T](proto T) T {
	i := Invoker(Bound[T]{
		proto: proto
	})
	b := i as Bound[T]
	return b.proto
}

pub fn box_own() string {
	return box(Ban{})
}

pub fn is_bound[T](i Invoker) bool {
	return i is Bound[T]
}

pub fn wrap[T](proto T) Invoker {
	return Bound[T]{
		proto: proto
	}
}
