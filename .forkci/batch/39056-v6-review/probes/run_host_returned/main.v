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

fn (h &Host) shown[T](x T) string {
	return '${h.offset}&${x}'
}

fn (h &Host) echo[T](x T) T {
	return x
}

fn kinds[A](h &Host, _ A) fn () string {
	return h.kind[A]
}

fn showing[A](h &Host, _ A) fn (A) string {
	return h.shown[A]
}

fn echoing[A](h &Host, _ A) fn (A) A {
	return h.echo[A]
}

fn main() {
	h := &Host{3}
	f := kinds(h, 1.5)
	println(f())
	g := showing(h, 's')
	println(g('t'))
	e := echoing(h, 1)
	println(e(4))
}
