struct Host {
	n int
}

fn (h Host) tag[T](x T) string {
	return '${h.n}:${x}'
}

fn main() {
	h := Host{3}
	println((h.tag[int])(5))
}
