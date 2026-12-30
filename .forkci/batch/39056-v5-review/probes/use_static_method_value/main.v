struct Host {
	offset int
}

fn Host.make[T](x T) string {
	return 'static ${x}'
}

fn (h Host) build[T](x T) string {
	return '${h.offset} ${x}'
}

fn run[A](a A) {
	f := Host.make[A]
	println(f(a))
	h := Host{1}
	g := h.build[A]
	println(g(a))
}

fn main() {
	run(1.5)
	run('s')
}
