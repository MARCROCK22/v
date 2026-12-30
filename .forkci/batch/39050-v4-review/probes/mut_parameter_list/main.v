fn part[T](mut s T) string {
	x := s[0..2]
	return '${x}'
}

fn main() {
	mut n := [1, 2, 3]
	println(part(mut n))
}
