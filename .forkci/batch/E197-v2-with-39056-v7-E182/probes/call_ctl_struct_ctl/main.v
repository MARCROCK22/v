struct Host {
	n int
}

fn (v Host) tag[T](x T) string {
	return '${v.n}:${x}'
}

fn main() {
	v := Host{3}
	println(v.tag[int](5))
	println(v.tag('x'))
}
