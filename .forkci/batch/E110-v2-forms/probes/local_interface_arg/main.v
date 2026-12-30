interface Speaker {
	speak() string
}

struct Dog {
	name string
}

fn (d Dog) speak() string {
	return d.name
}

fn first(s Speaker) string {
	return s.speak() + '!'
}

struct Box {
	n string = first(Dog{'rex'})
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
	first := fn (s Speaker) string {
		return 'other'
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
