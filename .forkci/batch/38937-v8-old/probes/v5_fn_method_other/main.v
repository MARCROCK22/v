import m

enum Kind {
	b
	a
}

fn (k Kind) twice() int {
	return -1
}

struct Mine {
	box m.Box
}

fn second() {
	b := Mine{}.box
	println(b.v)
}

fn main() {
	b := m.Box{}
	println(b.v)
	second()
	third(map[string]m.Box{}["q"])
	println(int(Kind.b))
	println(Kind.a)
	println(Kind.a.twice())
}

fn third(b m.Box) {
	println(b.v)
}
