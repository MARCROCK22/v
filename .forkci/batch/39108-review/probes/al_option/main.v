struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

type MaybeVecs = ?[]Vec

fn main() {
	mut o := MaybeVecs([Vec{1}])
	if o != none {
		o[0] += Vec{10}
		println(o[0].x)
	}
}
