import m


struct Mine {
	box m.Box
}

fn second() {
	b := Mine{}.box
	println(b.v.map(int(it)))
}

fn main() {
	b := m.Box{}
	println(b.v.map(int(it)))
	second()
	third(map[string]m.Box{}["q"])
}

fn third(b m.Box) {
	println(b.v.map(int(it)))
}
