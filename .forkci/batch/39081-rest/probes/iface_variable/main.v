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
	x := same(Id(2))
	println(text(x))
	y := Id(3)
	println(text(y))
}
