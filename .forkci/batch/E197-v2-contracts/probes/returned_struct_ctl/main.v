struct Host {
	n int
}

fn (v Host) tag[T](x T) string {
	return '${v.n}:${x}'
}

fn make() fn (int) string {
	v := Host{3}
	return v.tag[int]
}

fn main() {
	f := make()
	println(f(5))
}
