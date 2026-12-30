module lib

pub struct Ban {
pub:
	reason string
}

pub fn (b Ban) check() string {
	return 'lib check'
}

pub struct Bound[T] {
pub:
	proto T
}

pub struct Free {
pub:
	n int
}

pub interface Invoker {
	invoke() string
}

pub fn (b Bound[T]) invoke() string {
	return 'invoked'
}

pub fn open[T](_ T) T {
	i := Invoker(Bound[int]{})
	return (i as Bound[T]).proto
}

pub fn sum[S, T](s S, _ T) T {
	return (s as Bound[T]).proto
}

pub fn count[T](v T) int {
	items := [Invoker(Bound[T]{
		proto: v
	}), Invoker(Bound[int]{})]
	mut n := 0
	for it in items {
		if it is Bound[T] {
			n++
		}
	}
	return n
}
