module lib

pub struct St {
pub:
	reason string
}

pub fn (s St) check() string {
	return 'lib'
}

pub enum En {
	x
	y
}

pub fn (e En) check() string {
	return 'lib'
}

pub type Su = int | string

pub fn (s Su) check() string {
	return 'lib'
}

pub type Al = St

pub struct Ge[T] {
pub:
	r T
}

pub fn (g Ge[T]) check() string {
	return 'lib'
}

pub interface Invoker {
	invoke() string
}

pub interface Guard {
	check() string
}

pub interface Any {}

pub struct Bound[T] {
pub:
	proto T
}

pub fn (b Bound[T]) invoke() string {
	return 'invoked'
}

pub fn tests[T](proto T) string {
	i := Invoker(Bound[T]{
		proto: proto
	})
	m := match i {
		Bound[T] { 'm' }
		else { '-' }
	}
	g := $if T is Guard { 'guard' } $else { 'none' }
	return '${i is Bound[T]} ${i !is Bound[T]} ${m} ${g} ${i.invoke()}'
}

pub fn unwrap[T](proto T) T {
	i := Invoker(Bound[T]{
		proto: proto
	})
	return (i as Bound[T]).proto
}

pub fn clo[T](v T, f fn (T) string) string {
	h := fn [v, f] [T]() string {
		return f(v)
	}
	return h()
}
