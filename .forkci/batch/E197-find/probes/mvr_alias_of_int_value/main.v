type Id = int

fn (i Id) tag[T](x T) string {
	return '${int(i)}:${x}'
}

fn main() {
	v := Id(3)
	f := v.tag[int]
	println(f(5))
}
