struct Scale {
	by int
}

fn (s Scale) of[U](value U) int {
	return s.by * int(value)
}


fn ordered[T](s Scale, values []T) []T {
	return values.sorted(|a, b| s.of(a) < s.of(b))
}

fn main() {
	println(ordered(Scale{-1}, [1, 3, 2]))
}
