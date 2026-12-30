struct Scale {
	by int
}

fn (s Scale) of[U](value U) int {
	return s.by * int(value)
}


fn scaled[T](s Scale, values []T) []int {
	return values.map(|it| s.of(it))
}

fn main() {
	println(scaled(Scale{2}, [1, 3]))
}
