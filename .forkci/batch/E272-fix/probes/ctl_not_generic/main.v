struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

fn add(list []Vec, v Vec) {
	mut o := ?[]Vec(list)
	if o != none {
		o[0] += v
		println(o[0].x)
	}
}

fn main() {
	add([Vec{1}], Vec{10})
}
