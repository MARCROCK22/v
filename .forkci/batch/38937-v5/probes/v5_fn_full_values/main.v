import m

enum Kind {
	x
	y
}

struct Mine {
	box m.Box
}

fn second() {
	b := Mine{}.box
	println(int(b.v))
}

fn main() {
	b := m.Box{}
	println(int(b.v))
	second()
	third(map[string]m.Box{}["q"])
	println(int(Kind.y))
	println(Kind.x)
}

fn third(b m.Box) {
	println(int(b.v))
}
