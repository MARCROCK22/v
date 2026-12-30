fn same[T](x T) T {
	return x
}

fn up(s string) string {
	return s.to_upper()
}

fn main() {
	list := [1]
	println(same(list)[0]('x'))
}
