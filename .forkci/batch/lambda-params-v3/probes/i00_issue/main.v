struct Scale {
	factor int
}

fn (s Scale) of[T](value T) int {
	return s.factor * int(value)
}

fn main() {
	s := Scale{2}
	println([1, 2].map(|x| s.of(x)))
	println([1, 2].any(|x| s.of(x) == 4))
	println([1, 2].filter(|x| s.of(x) > 2))
	println([1, 2].sorted(|x, y| s.of(y) < s.of(x)))
}
