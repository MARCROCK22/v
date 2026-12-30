struct Host {
	n int
}

fn (h Host) tag[T](x T) string {
	return '${h.n}:${x}'
}

fn main() {
	v := Host{3}
	f := v.tag[int]
	println(f(5))
}
