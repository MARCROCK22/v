import m

enum Kind {
	b
	a
}

struct Mine {
	box m.Box
}

fn second() {
	b := Mine{}.box
	println(int(b.v.kind))
}

fn main() {
	b := m.Box{}
	println(int(b.v.kind))
	second()
	third(map[string]m.Box{}["q"])
	println(int(Kind.b))
	println(Kind.a)
}

fn third(b m.Box) {
	println(int(b.v.kind))
}
