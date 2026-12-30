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

fn run[A](s Slot, a A) {
	if s.v is Host {
		f := s.v.tagged[A]
		println(f(a))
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
