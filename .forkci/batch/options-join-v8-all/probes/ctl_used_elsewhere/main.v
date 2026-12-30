struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

struct Box[T] {
mut:
	f []T
}

fn (mut b Box[T]) add(v T) {
	b.f[0] += v
}

fn main() {
	mut b := Box[Vec]{
		f: [Vec{1}]
	}
	b.add(Vec{10} + Vec{5})
	println(b.f[0].x)
}
