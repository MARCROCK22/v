struct Vec {
mut:
	x int
}

fn add(list []Vec, v Vec) {
	mut o := ?[]Vec(list)
	if o != none {
		println(o[0].x + v.x)
	}
}

fn main() {
	add([Vec{1}], Vec{10})
}
