struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

struct Box[T] {
mut:
	f map[string]T
}

fn (mut b Box[T]) add(v T) {
	b.f['a'] += v
}

fn main() {
	mut b := Box[Vec]{
		f: {
			'a': Vec{1}
		}
	}
	b.add(Vec{10})
	println(b.f['a'].x)
}
