struct Pair[A, B] {
	a A
	b B
}

fn (p Pair[A, B]) third[C](_ C) string {
	return '${A.name}/${B.name}/${C.name}'
}

fn (p Pair[A, B]) two[C, D](_ C, _ D) string {
	return '${A.name}/${B.name}/${C.name}/${D.name}'
}

// The names of the parameters are those of the receiver, in another order.
fn run[B, C, A](b B, c C, a A) {
	p := Pair[C, B]{c, b}
	f := p.third[A]
	println(f(a))
	g := p.two[B, A]
	println(g(b, a))
	q := Pair[A, A]{a, a}
	k := q.two[C, B]
	println(k(c, b))
}

fn main() {
	run(1, 's', true)
	run('s', 1.5, u8(2))
}
