import m

fn twice(n int) int {
	return n * 100
}

fn look(shape m.Shape) {
	if shape is m.Box {
		b := shape
		println(b.v)
	} else {
		println("no box")
	}
}

fn main() {
	i := m.Item{}
	look(i.shape)
	look(i.bare)
	look(m.Shape{})
	println(twice(1))
}
