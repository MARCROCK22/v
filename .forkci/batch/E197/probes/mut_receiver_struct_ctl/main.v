struct Host {
	n int
}

fn (mut v Host) tag[T](x T) string {
	return '${v.n}:${x}'
}

fn main() {
	mut v := Host{3}
	f := v.tag[int]
	println(f(5))
}
