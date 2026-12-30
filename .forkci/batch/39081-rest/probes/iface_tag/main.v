type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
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
	println(text(same(Tag('b'))))
}
