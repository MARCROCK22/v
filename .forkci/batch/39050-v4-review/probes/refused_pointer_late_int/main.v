fn part[T](p &T) string {
	x := p[0..2]
	return '${x}'
}

fn main() {
	n := 5
	println(part(&n))
}
