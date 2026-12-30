type Id = int

fn (v Id) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn main() {
	v := Id(3)
	p := &v
	f := p.tag[int]
	println(f(5))
}
