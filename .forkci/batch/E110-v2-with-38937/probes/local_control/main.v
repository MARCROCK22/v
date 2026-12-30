fn first(n int) int {
	return n + 1
}

struct Box {
	n int = if first(1) == 2 { first(2) } else { first(3) }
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
	first := fn (n int) int {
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
