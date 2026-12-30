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

fn run(x Any, a int) {
	if x is Host && x.offset > 1 {
		f := x.tagged[int]
		println(f(a))
	}
}

fn main() {
	run(Host{2}, 5)
	run(Host{1}, 5)
}
