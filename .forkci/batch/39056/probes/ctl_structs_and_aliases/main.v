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

fn run(a string) {
	h := Holder[P]{P{1}}
	f := h.names[P]
	println(f(P{2}))
	g := h.names[Id]
	println(g(Id(2)))
	n := Names{'q'}
	k := n.names[string]
	println(k(a))
}

fn main() {
	run('s')
}
