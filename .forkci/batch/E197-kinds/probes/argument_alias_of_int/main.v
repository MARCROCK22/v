type Id = int

fn (v Id) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn use(f fn (int) string) {
	println(f(5))
}

fn main() {
	v := Id(3)
	use(v.tag[int])
}
