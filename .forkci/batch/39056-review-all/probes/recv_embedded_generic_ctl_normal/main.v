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

fn main() {
	w := Wrap[bool]{
		Holder: Holder[bool]{true}
		n:      1
	}
	f := w.names[int]
	println(f(1))
	d := Deep[bool]{
		Wrap: w
	}
	g := d.names[string]
	println(g('x'))
	p := Plain{
		Holder: Holder[string]{'q'}
	}
	k := p.names[int]
	println(k(1))
}
