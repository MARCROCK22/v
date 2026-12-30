struct Vec {
	mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

fn (a Vec) - (b Vec) Vec {
	return Vec{a.x - b.x}
}

fn (a Vec) * (b Vec) Vec {
	return Vec{a.x * b.x}
}

fn add(mut l []Vec) {
	l[0] += Vec{10}
}

fn main() {
	mut l := [Vec{1}]
	add(mut l)
	println(l[0].x)
}
