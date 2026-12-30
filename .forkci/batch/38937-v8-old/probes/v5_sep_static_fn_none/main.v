import m


struct Mine {
	box m.Box
}

fn second() {
	b := Mine{}.box
	println(b.v.r)
}

fn main() {
	b := m.Box{}
	println(b.v.r)
	second()
	third(map[string]m.Box{}["q"])
}

fn third(b m.Box) {
	println(b.v.r)
}
