fn same[T](x T) T {
	return x
}

fn part[T](s T) bool {
	return same(s)[0..2] in ['he', 'll']
}

fn main() {
	println(part('hello'))
}
