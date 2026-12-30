struct Host {
	n int
}

fn (v Host) tag[T](x T) string {
	return '${v.n}:${x}'
}

fn main() {
	v := Host{3}
	f := v.tag[int]
	g := v.tag[string]
	println(f(5))
	println(g('x'))
}
