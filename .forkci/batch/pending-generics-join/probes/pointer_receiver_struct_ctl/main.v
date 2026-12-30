struct Host {
	n int
}

fn (v &Host) tag[T](x T) string {
	return '${v.n}:${x}'
}

fn main() {
	v := Host{3}
	f := unsafe { v.tag[int] }
	println(f(5))
}
