struct Scale {
	by int
}

fn (s Scale) of[U](value U) int {
	return s.by * int(value)
}

fn apply[T](x T, f fn (T) T) T {
	return f(x)
}

fn nested[T](x T, n T) T {
	return apply(x, |a| apply(a, |b| a + b + n))
}

fn main() {
	println(nested(2, 1))
	println(nested('b', '!'))
}
