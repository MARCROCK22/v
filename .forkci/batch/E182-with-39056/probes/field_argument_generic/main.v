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

struct Slot {
	v Any
}

fn call[T](f fn (T) string, x T) string {
	return f(x)
}

fn run[A](s Slot, a A) {
	if s.v is Host {
		println(call(s.v.tagged[A], a))
	}
}

fn main() {
	run(Slot{
		v: Host{2}
	}, 5)
	run(Slot{
		v: Host{2}
	}, 's')
}
