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

fn run[A](x ?Host, a A) {
	if x == none {
		return
	}
	f := x.tagged[A]
	println(f(a))
}

fn main() {
	run(Host{2}, 5)
	run(Host{2}, 's')
}
