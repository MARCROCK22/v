struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

type Id = int
type Names = Holder[string]

struct P {
	n int
}

fn run[A](a A) {
	h := Holder[P]{P{1}}
	f := h.names[P]
	println(f(P{2}))
	g := h.names[Id]
	println(g(Id(2)))
	n := Names{'q'}
	k := n.names[A]
	println(k(a))
}

fn main() {
	run(1.5)
	run('s')
}
