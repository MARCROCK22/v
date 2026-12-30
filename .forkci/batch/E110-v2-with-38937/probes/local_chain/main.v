struct Part {
	n int
}

fn (p Part) next() Part {
	return Part{p.n + 1}
}

fn first() Part {
	return Part{3}
}

struct Box {
	n int = first().next().n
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
	println(b.n)
}

fn settings(s Settings) {
	b := s.Box
	println(b.n)
}

fn main() {
	first := fn () Part {
		return Part{90}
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
