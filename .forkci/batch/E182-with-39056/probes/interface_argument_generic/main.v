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

interface Named {
	offset int
}

struct Other {
	offset int
}

fn call[T](f fn (T) string, x T) string {
	return f(x)
}

fn run[A](x Named, a A) {
	if x is Host {
		println(call(x.tagged[A], a))
	}
}

fn main() {
	run(Host{2}, 5)
	run(Other{7}, 5)
	run(Host{2}, 's')
	run(Other{7}, 's')
}
