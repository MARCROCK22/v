struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

fn add[T](mut list []T, v T) {
	list[0] += v
}

fn main() {
	mut list := [Vec{1}]
	add(mut list, Vec{10})
	println(list[0].x)
}
