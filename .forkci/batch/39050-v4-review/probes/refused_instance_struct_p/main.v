struct P {
	x int
}

fn part[T](s T) string {
	x := s[0..1]
	return '${x}'
}

fn main() {
	println(part(P{1}))
}
