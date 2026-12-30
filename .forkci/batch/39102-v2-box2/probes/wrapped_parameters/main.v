@[generated]
module main

struct generic {
	n int
}

fn make(n int) generic {
	return generic{
		n: n
	}
}

fn maybe(n int) ?generic {
	if n < 0 {
		return none
	}
	return make(n)
}

fn or_that[T](x ?T, that T) T {
	return x or { that }
}

fn first[T](xs ...T) T {
	return xs[0]
}

fn read[T](x &T) T {
	return *x
}

fn change[T](mut x T, y T) {
	x = y
}

fn value_of[T](values map[string]T, key string) T {
	return values[key]
}

fn corner[T](xs [2]T) T {
	return xs[1]
}

fn main() {
	println(or_that(maybe(1), make(9)).n)
	println(or_that(maybe(-1), make(9)).n)
	println(first(make(2), make(3)).n)
	item := make(4)
	println(read(&item).n)
	mut other := make(5)
	change(mut other, make(6))
	println(other.n)
	values := {
		'a': make(7)
	}
	println(value_of(values, 'a').n)
	println(corner([make(0), make(8)]!).n)
}
