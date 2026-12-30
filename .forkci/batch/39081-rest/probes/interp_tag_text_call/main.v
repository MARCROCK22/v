type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

fn same[T](x T) T {
	return x
}

fn main() {
	println('a ${same(Tag('b'))} c')
}
