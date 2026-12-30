struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

struct Adder[T] {
	v T
}

fn (a Adder[T]) add(mut list []T) {
	list[0] += a.v
}

fn main() {
	mut list := [Vec{1}]
	Adder[Vec]{
		v: Vec{10}
	}.add(mut list)
	println(list[0].x)
}
