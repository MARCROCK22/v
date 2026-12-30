struct Host {
	n int
}

fn (v Host) tag[T](x T) string {
	return '${v.n}:${x}'
}

fn main() {
	f := Host{3}.tag[int]
	println(f(5))
}
