struct Pair {
	a int
}

fn (x Pair) + (y Pair) Pair {
	return Pair{x.a + y.a}
}

fn first(n int) Pair {
	return Pair{n}
}

struct Box {
	n Pair = first(1) + first(2)
}

@[params]
struct Settings {
	Box
	level int
}

struct Outer {
	box Box
}

fn show(b Box) {
	println(b.n.a)
}

fn settings(s Settings) {
	b := s.Box
	println(b.n.a)
}

fn main() {
	first := fn (n int) Pair {
		return Pair{90}
	}
	_ = first
	show(Box{})
	boxes := []Box{len: 1}
	show(boxes[0])
	pointer := &Box{}
	show(*pointer)
	show(Outer{}.box)
	settings()
	settings(level: 1)
}
