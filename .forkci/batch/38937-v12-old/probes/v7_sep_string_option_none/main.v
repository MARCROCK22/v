import m


struct Mine {
	box m.Box
}

fn second() {
	b := Mine{}.box
	println(int(b.v or { panic("none") }))
}

fn main() {
	b := m.Box{}
	println(int(b.v or { panic("none") }))
	second()
	third(map[string]m.Box{}["q"])
}

fn third(b m.Box) {
	println(int(b.v or { panic("none") }))
}
