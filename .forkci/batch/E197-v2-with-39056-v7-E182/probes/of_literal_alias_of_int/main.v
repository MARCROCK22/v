type Id = int

fn (v Id) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn main() {
	f := Id(3).tag[int]
	println(f(5))
}
