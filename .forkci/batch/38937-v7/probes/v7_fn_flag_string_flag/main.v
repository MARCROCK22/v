import m

enum Perm {
	x
	r
}

struct Mine {
	box m.Box
}

fn second() {
	b := Mine{}.box
	println(int(b.v))
}

fn main() {
	b := m.Box{}
	println(int(b.v))
	second()
	third(map[string]m.Box{}["q"])
	println(int(Perm.r))
	println(Perm.x)
}

fn third(b m.Box) {
	println(int(b.v))
}
