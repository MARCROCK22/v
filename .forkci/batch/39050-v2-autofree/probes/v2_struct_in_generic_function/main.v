fn wrap[T](x T) []T {
	return [x, x]
}

struct P {
	x int
}

fn same_text[T](x T) bool {
	list := wrap(x)
	return wrap(x)[..1].str() == list[..1].str()
}

fn main() {
	println(same_text(P{1}))
	println(same_text(2))
}
