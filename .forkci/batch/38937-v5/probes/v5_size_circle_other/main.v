import m

struct Circle {
	x int
	y int
	z int
}

type Num = string

enum Tiny as u64 {
	a
}

struct Mine {
	box m.Box
}

fn second() {
	b := Mine{}.box
	println(b.v == int(sizeof(m.Circle)))
}

fn main() {
	b := m.Box{}
	println(b.v == int(sizeof(m.Circle)))
	second()
	third(map[string]m.Box{}["q"])
	println(sizeof(Circle) == 3 * sizeof(int))
	println(sizeof(Num) == sizeof(string))
	println(sizeof(Tiny))
}

fn third(b m.Box) {
	println(b.v == int(sizeof(m.Circle)))
}
