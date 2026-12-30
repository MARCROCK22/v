type Id = int

fn (v Id) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn make() fn (int) string {
	v := Id(3)
	return v.tag[int]
}

fn main() {
	f := make()
	println(f(5))
}
