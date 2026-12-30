fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn kind[T](x T) string {
	_ = x
	return T.name
}

struct Box[T] {
mut:
	o ?T
}

fn (b Box[T]) run() {
	if b.o != none {
		show(b.o)
	}
	if b.o == none {
		return
	}
	println(kind(b.o))
}

fn (mut b Box[T]) end() {
	if b.o != none {
		b.o = none
		println(kind(b.o))
	}
}

fn main() {
	mut b := Box[int]{
		o: 3
	}
	b.run()
	b.end()
	c := Box[string]{
		o: 'a'
	}
	c.run()
}
