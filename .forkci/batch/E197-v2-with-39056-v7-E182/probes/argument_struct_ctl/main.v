struct Host {
	n int
}

fn (v Host) tag[T](x T) string {
	return '${v.n}:${x}'
}

fn use(f fn (int) string) {
	println(f(5))
}

fn main() {
	v := Host{3}
	use(v.tag[int])
}
