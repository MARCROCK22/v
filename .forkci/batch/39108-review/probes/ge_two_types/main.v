struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

struct Num {
mut:
	x int
}

fn (a Num) + (b Num) Num {
	return Num{a.x * b.x}
}

fn add[T](mut list []T, v T) {
	list[0] += v
}

fn main() {
	mut l := [Vec{1}]
	add(mut l, Vec{10})
	mut m := [Num{3}]
	add(mut m, Num{10})
	println(l[0].x)
	println(m[0].x)
}
