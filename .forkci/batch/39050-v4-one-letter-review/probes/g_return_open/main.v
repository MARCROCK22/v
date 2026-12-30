fn same[T](x T) T {
	return x
}

fn part[T](s T) T {
	return same(s)[0..2]
}

fn main() {
	println(part('hello'))
}
