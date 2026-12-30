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

struct Box {
	mut:
	list ?[]Vec
}

fn main() {
	mut b := Box{
		list: [Vec{1}]
	}
	if b.list != none {
		b.list[0] += Vec{10}
		println(b.list[0].x)
	}
}
