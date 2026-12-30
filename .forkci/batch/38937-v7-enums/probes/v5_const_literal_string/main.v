import m

fn twice(s string) string {
	return s + s
}

const size = 'mine'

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
	println(twice(size))
}

fn third(b m.Box) {
	println(b.v)
}
