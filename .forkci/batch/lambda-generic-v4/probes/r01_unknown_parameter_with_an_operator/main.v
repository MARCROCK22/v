struct Scale {
	by int
}

fn (s Scale) of[U](value U) int {
	return s.by * int(value)
}


fn each[T, R](values []T, f fn (T) R) []R {
	mut out := []R{}
	for value in values {
		out << f(value)
	}
	return out
}

fn masked[T](s Scale, values []T) []int {
	return each(values, |x| s.of(x & 1))
}

fn main() {
	println(masked(Scale{5}, [2, 3]))
}
