struct Host {
	n int
}

fn (h Host) tag[T](x T) string {
	return '${h.n}:${x}'
}

fn main() {
	v := Host{3}
	println(v.tag[int](5))
}
