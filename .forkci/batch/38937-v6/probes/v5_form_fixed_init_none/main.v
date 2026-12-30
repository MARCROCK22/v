import m


struct Mine {
	box m.Box
}

fn second() {
	b := Mine{}.box
	println(int(b.v[1]))
}

fn main() {
	b := m.Box{}
	println(int(b.v[1]))
	second()
	third(map[string]m.Box{}["q"])
}

fn third(b m.Box) {
	println(int(b.v[1]))
}
