@[params]
struct Options {
	size int = 5
	step int
}

fn first(o Options) int {
	return o.size * 10 + o.step
}

struct Box {
	n int = first(step: 2)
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
	first := fn (o Options) int {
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
