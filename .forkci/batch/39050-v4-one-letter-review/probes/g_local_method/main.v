fn same[T](x T) T {
	return x
}

fn part[T](s T) string {
	x := same(s)[0..2]
	return x.to_upper()
}

fn main() {
	println(part('hello'))
}
