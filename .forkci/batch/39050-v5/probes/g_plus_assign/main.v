fn same[T](x T) T {
	return x
}

fn part[T](s T) string {
	mut out := 'a'
	out += same(s)[0..2]
	return out
}

fn main() {
	println(part('hello'))
}
