fn same[T](x T) T {
	return x
}

fn part[T](s T) string {
	return 'x' + same(s)[0..2]
}

fn main() {
	println(part('hello'))
}
