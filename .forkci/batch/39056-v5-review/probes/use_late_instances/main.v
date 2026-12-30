struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) echo[U](u U) U {
	return u
}

struct Host {
	offset int
}

fn (h Host) down[T](x T, n int) int {
	if n == 0 {
		return 0
	}
	f := h.down[T]
	return 1 + f(x, n - 1)
}

fn (h Host) ping[T](x T, n int) int {
	if n == 0 {
		return 0
	}
	f := h.pong[T]
	return 1 + f(x, n - 1)
}

fn (h Host) pong[T](x T, n int) int {
	if n == 0 {
		return 0
	}
	f := h.ping[T]
	return 10 + f(x, n - 1)
}

struct Data {
	a u8
	b string
	c f32
}

// These instances are asked for only when the loop over the fields is unrolled.
fn show[A](a A) string {
	h := Host{}
	f := h.down[A]
	g := h.ping[A]
	k := Holder[A]{a}
	n := k.names[A]
	return '${f(a, 3)} ${g(a, 3)} ${n(a)}'
}

fn each[T](v T) {
	$for field in T.fields {
		println(show(v.$(field.name)))
	}
}

fn main() {
	each(Data{1, 'x', 2.5})
}
