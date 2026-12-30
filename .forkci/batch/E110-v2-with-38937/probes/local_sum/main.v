struct Circle {
	r int
}

struct Line {
	l int
}

type Shape = Circle | Line

fn first() Line {
	return Line{3}
}

struct Box {
	n Shape = first()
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
	println((b.n as Line).l)
}

fn settings(s Settings) {
	b := s.Box
	println((b.n as Line).l)
}

fn main() {
	first := fn () Line {
		return Line{90}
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
