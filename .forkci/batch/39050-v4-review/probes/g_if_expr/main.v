fn same[T](x T) T {
	return x
}

fn part[T](s T) string {
	return if arguments().len > 0 { same(s)[0..2] } else { 'no' }
}

fn main() {
	println(part('hello'))
}
