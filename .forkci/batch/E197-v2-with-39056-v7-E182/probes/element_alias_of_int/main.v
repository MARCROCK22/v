type Id = int

fn (v Id) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn main() {
	v := Id(3)
	fs := [v.tag[int]]
	println(fs[0](5))
}
