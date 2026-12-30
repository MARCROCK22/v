import shapes as sh

struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn run[A](a A) {
	shapes := Wrapped[A]{a}
	f := shapes.names[A]
	r := f(a)
	println(r)
	println(sh.sample.n)
}

fn main() {
	run(u8(1))
	run('s')
}
