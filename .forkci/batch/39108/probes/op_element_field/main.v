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

struct Item {
	mut:
	v Vec
}

fn main() {
	mut o := ?[]Item([Item{
				v: Vec{1}
			}])
	if o != none {
		o[0].v += Vec{10}
		println(o[0].v.x)
	}
}
