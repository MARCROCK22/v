struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

fn main() {
	f := fn (l []Vec) int {
		mut o := ?[]Vec(l)
		if o != none {
			o[0] += Vec{10}
			return o[0].x
		}
		return 0
	}
	println(f([Vec{1}]))
}
