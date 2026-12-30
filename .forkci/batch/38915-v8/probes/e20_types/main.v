struct Holder[T] {
mut:
	items []T
}

fn (h Holder[T]) conv[U](f fn (T) U) []U {
	mut r := []U{}
	for i in h.items {
		r << f(i)
	}
	return r
}

fn (h Holder[T]) first_or[U](u U, d T) !T {
	if h.items.len == 0 {
		return error('empty ${u}')
	}
	return h.items[0]
}

fn (h Holder[T]) pair[U](u U) (T, U) {
	return h.items[0], u
}

struct Outer[A, B] {
	Holder[B]
	a A
}

fn main() {
	o := Outer[bool, int]{
		items: [1, 2]
	}
	println(o.conv(fn (i int) string {
		return 'n${i}'
	}))
	println(o.conv[f64](fn (i int) f64 {
		return f64(i) / 2
	}))
	println(o.first_or('x', 3)!)
	println(Outer[bool, int]{}.first_or('x', 3) or { println(err); 9 })
	a, b := o.pair('p')
	println('${a} ${b}')
	c, d := o.pair[f64](1.5)
	println('${c} ${d}')
}
