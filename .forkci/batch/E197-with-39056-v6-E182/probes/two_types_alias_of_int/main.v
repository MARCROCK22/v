type Id = int

fn (v Id) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn main() {
	v := Id(3)
	f := v.tag[int]
	g := v.tag[string]
	println(f(5))
	println(g('x'))
}
