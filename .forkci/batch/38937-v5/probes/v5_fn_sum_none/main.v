import m


struct Mine {
	box m.Box
}

fn second() {
	b := Mine{}.box
	println(int(b.v as m.Kind))
}

fn main() {
	b := m.Box{}
	println(int(b.v as m.Kind))
	second()
	third(map[string]m.Box{}["q"])
}

fn third(b m.Box) {
	println(int(b.v as m.Kind))
}
