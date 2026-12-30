type Id = int

fn (v Id) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn main() {
	vs := [Id(4), Id(3)]
	f := vs[1].tag[int]
	println(f(5))
}
