type Id = int

fn (v Id) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn main() {
	v := Id(3)
	println(v.tag[int](5))
	println(v.tag('x'))
}
