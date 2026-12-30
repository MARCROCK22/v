fn same[T](x T) T {
	return x
}

fn up(s string) string {
	return s.to_upper()
}

fn all() []fn (string) string {
	return [up]
}

fn main() {
	println(same(1))
	list := [up]
	f := same(list)[0]
	println(f('x'))
}
