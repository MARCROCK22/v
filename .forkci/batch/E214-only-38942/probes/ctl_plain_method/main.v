struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

struct Box {
mut:
	f []Vec
}

fn (mut b Box) add(v Vec) {
	b.f[0] += v
}

fn main() {
	mut b := Box{
		f: [Vec{1}]
	}
	b.add(Vec{10})
	println(b.f[0].x)
}
