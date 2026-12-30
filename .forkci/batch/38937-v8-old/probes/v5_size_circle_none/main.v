import m


struct Mine {
	box m.Box
}

fn second() {
	b := Mine{}.box
	println(b.v == int(sizeof(m.Circle)))
}

fn main() {
	b := m.Box{}
	println(b.v == int(sizeof(m.Circle)))
	second()
	third(map[string]m.Box{}["q"])
}

fn third(b m.Box) {
	println(b.v == int(sizeof(m.Circle)))
}
