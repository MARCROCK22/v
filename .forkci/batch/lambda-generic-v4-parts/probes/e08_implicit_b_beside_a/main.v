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

fn main() {
	println([3, 1, 2].sorted(|a, y| a < b))
}
