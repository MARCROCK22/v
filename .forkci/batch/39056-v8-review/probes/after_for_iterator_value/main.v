import shapes

struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

struct Once[T] {
mut:
	left []Wrapped[T]
}

fn (mut o Once[T]) next() ?Wrapped[T] {
	if o.left.len == 0 {
		return none
	}
	return o.left.pop()
}

fn run[A](a A) {
	for shapes in Once[A]{
		left: [Wrapped[A]{a}]
	} {
		println(shapes.value)
	}
	f := shapes.names[A]
	r := f(a)
	println(r)
}

fn main() {
	run(u8(1))
	run('s')
}
