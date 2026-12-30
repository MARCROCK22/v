struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

fn main() {
	o := ?[]Vec([Vec{1}])
	x := (o or { []Vec{len: 1} })[0] + Vec{10}
	println(x.x)
}
