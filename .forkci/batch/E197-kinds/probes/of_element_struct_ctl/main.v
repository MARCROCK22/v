struct Host {
	n int
}

fn (v Host) tag[T](x T) string {
	return '${v.n}:${x}'
}

fn main() {
	vs := [Host{4}, Host{3}]
	f := vs[1].tag[int]
	println(f(5))
}
