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
	list []Vec
}

fn main() {
	mut o := ?Box(Box{
			list: [Vec{1}]
		})
	if o != none {
		o.list[0] += Vec{10}
		println(o.list[0].x)
	}
}
