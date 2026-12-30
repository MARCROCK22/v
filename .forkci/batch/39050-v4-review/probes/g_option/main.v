fn same[T](x T) T {
	return x
}

fn maybe[T](s T) ?string {
	return same(s)[0..2]
}

fn part[T](s T) string {
	return maybe(s) or { 'none' }
}

fn main() {
	println(part('hello'))
}
