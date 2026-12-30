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

type Any = Host | int

fn run[A](x Any, a A) {
	if x is Host {
		f := x.plain
		println(f(4))
		println(x.plain(4))
	}
	println(a)
}

fn main() {
	run(Host{2}, 5)
	run(Host{2}, 's')
}
