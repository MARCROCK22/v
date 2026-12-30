import m


struct Mine {
	box m.Box
}

fn second() {
	b := Mine{}.box
	println(b.v == int(sizeof(m.Tiny)))
}

fn main() {
	b := m.Box{}
	println(b.v == int(sizeof(m.Tiny)))
	second()
	third(map[string]m.Box{}["q"])
}

fn third(b m.Box) {
	println(b.v == int(sizeof(m.Tiny)))
}
