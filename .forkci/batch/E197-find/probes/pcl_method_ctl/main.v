struct Host {
	n int
}

fn (h Host) tag(x int) string {
	return '${h.n}:${x}'
}

fn main() {
	h := Host{3}
	println((h.tag)(5))
}
