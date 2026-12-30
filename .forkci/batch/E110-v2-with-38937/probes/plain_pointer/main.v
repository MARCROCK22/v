@[heap]
struct Node {
	n int
}

fn first() &Node {
	return &Node{3}
}

struct Box {
	n &Node = first()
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
	println(b.n.n)
}

fn settings(s Settings) {
	b := s.Box
	println(b.n.n)
}

fn main() {
	show(Box{})
	boxes := []Box{len: 1}
	show(boxes[0])
	pointer := &Box{}
	show(*pointer)
	show(Outer{}.box)
	settings()
	settings(level: 1)
}
