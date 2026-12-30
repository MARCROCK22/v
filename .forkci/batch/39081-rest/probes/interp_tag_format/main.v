type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

fn same[T](x T) T {
	return x
}

fn main() {
	println('${same(Tag('b')):4}|')
	println('${Tag('b'):4}|')
}
