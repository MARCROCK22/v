struct Circle {
	r int
}

struct Line {
	l int
}

type Shape = Circle | Line

fn first(s Shape) int {
	return if s is Line { s.l } else { 0 }
}

struct Box {
	n int = first(Line{3})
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
	first := fn (s Shape) int {
		return 90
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
