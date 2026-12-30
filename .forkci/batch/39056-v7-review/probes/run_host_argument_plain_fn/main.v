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

fn take(f fn () string) string {
	return f()
}

fn take_int(f fn (int) string) string {
	return f(7)
}

fn take_same(f fn (int) int) int {
	return f(7)
}

fn run[A](a A) {
	h := Host{3}
	p := &h
	println(take(p.kind[A]))
	println(take_int(h.tagged[int]))
	println(take_same(h.same[int]))
	println(a)
}

fn main() {
	run(1.5)
	run('s')
}
