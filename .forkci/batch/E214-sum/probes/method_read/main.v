struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

struct Box[T] {
mut:
	o ?[]T
}

fn (mut b Box[T]) add(v T) {
	if b.o != none {
		b.o[0] += v
	}
}

fn (b Box[T]) first() T {
	if b.o != none {
		return b.o[0]
	}
	return T{}
}

fn main() {
	mut b := Box[Vec]{
		o: [Vec{1}]
	}
	b.add(Vec{10})
	println(b.first().x)
}
