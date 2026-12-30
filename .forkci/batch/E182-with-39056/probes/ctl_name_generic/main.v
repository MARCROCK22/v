struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return '${h.offset}:${x}:${T.name}'
}

fn (h Host) kind[T]() string {
	return '${h.offset}/${T.name}'
}

fn (h Host) plain(x int) string {
	return '${h.offset}-${x}'
}

fn run[A](x Host, a A) {
	f := x.tagged[A]
	println(f(a))
	println(x.tagged[A](a))
}

fn main() {
	run(Host{2}, 5)
	run(Host{2}, 's')
}
