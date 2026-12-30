struct Scale {
	by int
}

fn (s Scale) of[U](value U) int {
	return s.by * int(value)
}

fn (s Scale) name[U](_ U) string {
	return U.name
}

fn kind[U](_ U) string {
	return U.name
}

fn ordered[T](s Scale, xs []T) []T {
	return xs.sorted(|a, y| s.of(a) < s.of(b))
}

fn main() {
	println(ordered(Scale{1}, [3, 1, 2]))
}
