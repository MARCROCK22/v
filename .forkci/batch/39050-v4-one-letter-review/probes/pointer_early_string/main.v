fn same[T](x T) T {
	return x
}

fn part[T](p &T) string {
	return same(p[0..2]).to_upper()
}

fn main() {
	s := 'hello'
	println(part(&s))
}
