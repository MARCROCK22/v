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

fn maybe[T](x T, ok bool) ?T {
	if ok {
		return x
	}
	return none
}

fn attempt[T](x T, ok bool) !T {
	if ok {
		return x
	}
	return error('no')
}

fn twice[T](x T) []T {
	return [x, x]
}

fn both[T, U](x T, y U) (U, T) {
	return y, x
}

fn main() {
	println((maybe(make(1), true) or { make(0) }).n)
	println((maybe(make(1), false) or { make(0) }).n)
	println((attempt(make(2), true) or { make(0) }).n)
	attempt(make(2), false) or { println(err) }
	println(twice(make(3)).len)
	a, b := both(make(4), 'five')
	println('${a} ${b.n}')
}
