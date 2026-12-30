fn wrap[T](x T) []T {
	return [x, x]
}

struct P {
	x int
}

fn main() {
	println(wrap(P{1})[..1].str().replace('\n', ' '))
}
