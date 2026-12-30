struct Host {
	n int
}

fn (v Host) tag[T](x T) string {
	return '${v.n}:${x}'
}

fn main() {
	v := Host{3}
	fs := [v.tag[int]]
	println(fs[0](5))
}
