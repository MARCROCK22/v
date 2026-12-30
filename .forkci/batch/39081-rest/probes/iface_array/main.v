type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

interface Shown {
	str() string
}

fn text(value Shown) string {
	return value.str()
}

fn same[T](x T) T {
	return x
}

fn main() {
	mut a := []Shown{}
	a << same(Id(2))
	a << Id(3)
	for s in a {
		println(s.str())
	}
}
