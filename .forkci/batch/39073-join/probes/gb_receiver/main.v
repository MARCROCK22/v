fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn kind[T](x T) string {
	return T.name
}

fn id[T](x T) T {
	return x
}

fn same[T](a T, b T) string {
	return T.name
}

fn opt[T](x ?T) string {
	return T.name
}

fn first[T](a []T) string {
	return T.name
}

fn count[T](all ...T) string {
	return '${T.name} ${all.len}'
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
