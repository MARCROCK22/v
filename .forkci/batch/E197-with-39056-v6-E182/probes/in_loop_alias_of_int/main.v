type Id = int

fn (v Id) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn main() {
	mut fs := []fn (int) string{}
	for v in [Id(3), Id(4)] {
		fs << v.tag[int]
	}
	for f in fs {
		println(f(5))
	}
}
