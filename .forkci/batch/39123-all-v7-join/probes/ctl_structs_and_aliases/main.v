struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

type Id = int

struct Point {
	n int
}

fn main() {
	h := Holder[Point]{Point{1}}
	f := h.names[Point]
	println(f(Point{2}))
	g := h.names[Id]
	println(g(Id(2)))
}
