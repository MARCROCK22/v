fn first(n int) fn () int {
	return fn [n] () int {
		return n * 3
	}
}

struct Box {
	n int = first(2)()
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
	first := fn (n int) fn () int {
		return fn () int {
			return 90
		}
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
