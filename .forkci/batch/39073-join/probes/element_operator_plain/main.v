struct Vec {
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

fn main() {
	mut o := [Vec{1}]
	o[0] += Vec{10}
	println(o[0].x)
}
