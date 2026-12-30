struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

fn add[T](list []T, v T) {
	mut o := ?[]T(list)
	if o != none {
		o[0] += v
		println(o[0].x)
	}
}

fn first(list ?[]Vec) int {
	l := list or { return 0 }
	return l[0].x
}

fn main() {
	println((Vec{1} + Vec{2}).x)
	println(first([Vec{5}]))
	add([Vec{1}], Vec{10})
}
