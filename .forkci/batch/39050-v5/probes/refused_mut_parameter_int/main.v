fn part[T](mut s T) string {
	x := s[0..2]
	return '${x}'
}

fn main() {
	mut n := 5
	println(part(mut n))
}
