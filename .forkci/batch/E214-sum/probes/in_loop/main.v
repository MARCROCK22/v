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
	for i in 0 .. b.f.len {
		b.f[i] += v
	}
}

fn main() {
	mut b := Box[Vec]{
		f: [Vec{1}, Vec{2}]
	}
	b.add(Vec{10})
	println(b.f[0].x + b.f[1].x)
}
