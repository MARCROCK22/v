type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

fn same[T](x T) T {
	return x
}

fn main() {
	x := same(Tag('b'))
	println('${x}')
	y := Tag('c')
	println('${y}')
}
