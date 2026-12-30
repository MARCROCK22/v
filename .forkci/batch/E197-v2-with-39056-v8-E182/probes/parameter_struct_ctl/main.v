struct Host {
	n int
}

fn (v Host) tag[T](x T) string {
	return '${v.n}:${x}'
}

fn run(v Host) {
	f := v.tag[int]
	println(f(5))
}

fn main() {
	run(Host{3})
}
