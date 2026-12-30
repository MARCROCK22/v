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

struct Box {
	value Shown
}

fn main() {
	b := Box{
		value: same(Id(2))
	}
	println(b.value.str())
}
