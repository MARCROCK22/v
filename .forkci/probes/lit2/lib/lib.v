module lib

pub struct Ban {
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

pub fn wrap[T](proto T) Invoker {
	return Bound[T]{
		proto: proto
	}
}

pub fn lit(i Invoker) bool {
	return i is Bound[Ban]
}

pub fn litg[T](i Invoker, x T) bool {
	return i is Bound[Ban]
}

pub fn litm(i Invoker) bool {
	return match i {
		Bound[Ban] { true }
		else { false }
	}
}

pub fn litmg[T](i Invoker, x T) bool {
	return match i {
		Bound[Ban] { true }
		else { false }
	}
}

pub fn mg[T](i Invoker, x T) bool {
	return match i {
		Bound[T] { true }
		else { false }
	}
}

pub fn b1[T](proto T) bool {
	i := Invoker(Bound[T]{
		proto: proto
	})
	return i is Bound[Ban]
}

pub fn b2[T](i Invoker, x T) string {
	return '${i is Bound[T]} ${i is Bound[Ban]}'
}

pub fn b3[T](i Invoker, x T) string {
	return '${i is Bound[Ban]} ${i is Bound[T]}'
}

pub interface Any {}

pub fn d1[T](v T) string {
	i := Any(v)
	m := match i {
		T { 'm' }
		else { '-' }
	}
	n := if i !is T { 'n' } else { '-' }
	l := if i is Ban { 'L' } else { '-' }
	return '${i is T} ${m} ${n} ${l}'
}

pub fn d2[T](v T) T {
	i := Any(v)
	if i is T {
		return *i
	}
	return i as T
}

pub fn d3[T](v []T) string {
	i := Any(v)
	return '${i is []T} ${i is []Ban}'
}

pub fn d4[T](v map[string]T) string {
	i := Any(v)
	return '${i is map[string]T} ${i is map[string]Ban}'
}
