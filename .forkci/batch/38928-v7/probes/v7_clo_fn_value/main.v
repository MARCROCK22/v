import m

fn twice(s string) string {
	return s + s
}

fn look(shape m.Shape) {
	if shape is m.Box {
		b := shape
		println(b.v(4))
	} else {
		println("no box")
	}
}

fn main() {
	i := m.Item{}
	look(i.shape)
	look(i.bare)
	look(m.Shape{})
	println(twice('a'))
}
