struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) echo[U](u U) U {
	return u
}

fn run[A](a A) {
	h := Holder[A]{a}
	p := &h
	f := (*p).names[int]
	println(f(1))
	g := (h).names[bool]
	println(g(true))
	k := p.names[A]
	println(k(a))
}

fn main() {
	run(1.5)
	run('s')
}
