fn same[T](x T) T {
	return x
}

fn up(s string) string {
	return s.to_upper()
}

fn part[T](s T) string {
	return up(same(s)[0..2])
}

fn main() {
	println(part('hello'))
}
