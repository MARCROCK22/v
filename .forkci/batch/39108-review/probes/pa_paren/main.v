struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

fn main() {
	mut o := ?[]Vec([Vec{1}])
	if o != none {
		x := (o)[0] + Vec{10}
		println(x.x)
	}
}
