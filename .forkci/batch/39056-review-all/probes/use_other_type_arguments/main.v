struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) echo[U](u U) U {
	return u
}

struct Point {
	n int
}

enum Color {
	red
}

fn run[A](a A) {
	h := Holder[int]{1}
	f := h.echo[A]
	x := f(a)
	println(typeof(x).name)
	g := h.names[A]
	println(g(a))
}

fn main() {
	run(Point{1})
	run(&Point{2})
	run([1, 2])
	run({
		'k': 1
	})
	run(Holder[int]{3})
	run(Color.red)
}
