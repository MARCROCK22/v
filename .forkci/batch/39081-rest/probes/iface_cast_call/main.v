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
	s := Shown(same(Id(2)))
	println(s.str())
}
