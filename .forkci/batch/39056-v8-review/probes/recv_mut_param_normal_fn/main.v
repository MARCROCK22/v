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

struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) echo[U](u U) U {
	return u
}

fn show(mut h Host, mut k Holder[string]) {
	f := h.tagged[int]
	println(f(1))
	g := k.names[int]
	println(g(1))
}

fn (mut h Host) go_on(x int) {
	f := h.tagged[int]
	println(f(x))
}

fn main() {
	mut h := Host{3}
	mut k := Holder[string]{'q'}
	show(mut h, mut k)
	h.go_on(9)
}
