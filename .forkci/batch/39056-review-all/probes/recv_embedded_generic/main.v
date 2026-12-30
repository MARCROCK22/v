struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) echo[U](u U) U {
	return u
}

struct Wrap[T] {
	Holder[T]
	n int
}

struct Plain {
	Holder[string]
}

struct Deep[T] {
	Wrap[T]
}

fn run[A](a A) {
	w := Wrap[A]{
		Holder: Holder[A]{a}
		n:      1
	}
	f := w.names[int]
	println(f(1))
	d := Deep[A]{
		Wrap: w
	}
	g := d.names[A]
	println(g(a))
	p := Plain{
		Holder: Holder[string]{'q'}
	}
	k := p.names[A]
	println(k(a))
	q := &d
	m := q.names[bool]
	println(m(true))
}

fn main() {
	run(1.5)
	run('s')
}
