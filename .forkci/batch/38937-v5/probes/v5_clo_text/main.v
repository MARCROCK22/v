import m

const name = 5

struct Mine {
	box m.Box
}

fn second() {
	b := Mine{}.box
	println(b.v(4))
}

fn main() {
	b := m.Box{}
	println(b.v(4))
	second()
	third(map[string]m.Box{}["q"])
	println(name)
}

fn third(b m.Box) {
	println(b.v(4))
}
