struct Pair[A, B] {
	a A
	b B
}

fn (p Pair[A, B]) third[C](_ C) string {
	return '${A.name},${B.name},${C.name}'
}

fn (p Pair[A, B]) two[C, D](_ C, _ D) string {
	return '${A.name},${B.name},${C.name},${D.name}'
}

fn main() {
	p := Pair[int, string]{1, 'x'}
	f := p.third[int, string, bool]
	println(f(true))
	g := p.third[f64]
	println(g(1.5))
	h := p.two[int, string, bool, f64]
	println(h(true, 1.5))
	k := p.two[bool, f64]
	println(k(true, 1.5))
}
