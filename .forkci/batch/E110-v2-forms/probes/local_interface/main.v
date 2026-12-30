interface Speaker {
	speak() string
}

struct Dog {
	name string
}

fn (d Dog) speak() string {
	return d.name
}

fn first() Dog {
	return Dog{'rex'}
}

struct Box {
	n Speaker = first()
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
	println(b.n.speak())
}

fn settings(s Settings) {
	b := s.Box
	println(b.n.speak())
}

fn main() {
	first := fn () Dog {
		return Dog{'other'}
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
