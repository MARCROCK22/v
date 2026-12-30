import m

fn twice(n int) int {
	return n * 100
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
	println(twice(1))
}

fn third(b m.Box) {
	println(b.v)
}
