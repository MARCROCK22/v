struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return '${h.offset}:${x}'
}

fn (h &Host) by_ref[T](x T) string {
	return '${h.offset}&${x}'
}

fn (mut h Host) add[T](xs []T) int {
	h.offset += xs.len
	return h.offset
}

fn (h Host) first[T](xs []T) T {
	return xs[0]
}

type Any = Host | int

fn run[A](x Any, a A) {
	if x is Host {
		f := x.tagged[A]
		println(f(a))
	}
}

fn main() {
	run(Host{2}, 1.5)
	run(Host{3}, 's')
}
