fn first() ?int {
	return 3
}

struct Box {
	n ?int = first()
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
	println(b.n or { 0 })
}

fn settings(s Settings) {
	b := s.Box
	println(b.n or { 0 })
}

fn main() {
	first := fn () ?int {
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
