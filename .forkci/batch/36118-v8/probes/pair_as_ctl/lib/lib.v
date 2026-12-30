module lib

pub struct Ban {
pub:
	reason string
}

pub interface Invoker {
	invoke() string
}

pub struct Pair[T, U] {
pub:
	first  T
	second U
}

pub fn (p Pair[T, U]) invoke() string {
	return 'pair'
}

pub fn first[T](v T) T {
	i := Invoker(Pair[T, Ban]{
		first: v
	})
	return (i as Pair[T, Ban]).first
}

pub fn second[T](v T) T {
	i := Invoker(Pair[Ban, T]{
		second: v
	})
	return (i as Pair[Ban, T]).second
}
