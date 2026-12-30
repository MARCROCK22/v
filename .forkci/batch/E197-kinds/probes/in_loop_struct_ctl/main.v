struct Host {
	n int
}

fn (v Host) tag[T](x T) string {
	return '${v.n}:${x}'
}

fn main() {
	mut fs := []fn (int) string{}
	for v in [Host{3}, Host{4}] {
		fs << v.tag[int]
	}
	for f in fs {
		println(f(5))
	}
}
