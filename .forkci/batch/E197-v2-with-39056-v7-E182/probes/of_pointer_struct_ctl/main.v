struct Host {
	n int
}

fn (v Host) tag[T](x T) string {
	return '${v.n}:${x}'
}

fn main() {
	v := Host{3}
	p := &v
	f := p.tag[int]
	println(f(5))
}
