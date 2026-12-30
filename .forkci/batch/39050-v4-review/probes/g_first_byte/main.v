fn same[T](x T) T {
	return x
}

fn part[T](s T) u8 {
	return same(s)[0..2][0]
}

fn main() {
	println(part('hello'))
}
