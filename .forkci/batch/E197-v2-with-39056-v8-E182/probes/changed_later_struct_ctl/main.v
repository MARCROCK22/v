struct Host {
	n int
}

fn (v Host) tag[T](x T) string {
	return '${v.n}:${x}'
}

fn main() {
	mut v := Host{3}
	f := v.tag[int]
	v = Host{4}
	println(f(5))
	println(v.tag[int](5))
}
