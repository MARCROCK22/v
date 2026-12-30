struct Scale {
	by int
}

fn (s Scale) of[U](value U) int {
	return s.by * int(value)
}


fn large[T](s Scale, values []T) []T {
	return values.filter(|it| s.of(it) > 2)
}

fn main() {
	println(large(Scale{2}, [1, 3]))
	println([1, 3].any(|it| Scale{2}.of(it) == 6))
}
