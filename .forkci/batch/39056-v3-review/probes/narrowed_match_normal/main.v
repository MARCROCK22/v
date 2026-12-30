struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return '${h.offset}:${x}'
}

fn (h Host) same[T](x T) T {
	return x
}

fn (h Host) first[T](xs []T) T {
	return xs[0]
}

fn (h Host) many[T](x T) []T {
	return [x, x]
}

fn (h Host) maybe[T](x T, ok bool) ?T {
	return if ok { x } else { none }
}

fn (h &Host) kind[T]() string {
	return T.name
}

type Any = Host | int

fn run(x Any, a int) {
	match x {
		Host {
			f := x.tagged[int]
			println(f(a))
		}
		else {}
	}
}

fn main() {
	run(Host{2}, 5)
}
