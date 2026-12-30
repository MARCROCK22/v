struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

fn main() {
	mut l := [Vec{1}]
	l[0] += Vec{10}
	println(l[0].x)
}
