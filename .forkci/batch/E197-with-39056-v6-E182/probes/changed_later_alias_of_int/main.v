type Id = int

fn (v Id) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn main() {
	mut v := Id(3)
	f := v.tag[int]
	v = Id(4)
	println(f(5))
	println(v.tag[int](5))
}
