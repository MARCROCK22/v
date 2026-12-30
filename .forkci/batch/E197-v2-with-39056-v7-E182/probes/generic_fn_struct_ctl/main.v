struct Host {
	n int
}

fn (v Host) tag[T](x T) string {
	return '${v.n}:${x}'
}

fn run[T](x T) {
	v := Host{3}
	f := v.tag[T]
	println(f(x))
}

fn main() {
	run(5)
	run('x')
}
