struct Vec {
mut:
	x int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x}
}

type Numbers = []int

fn main() {
	mut o := ?[]int([1])
	if o != none {
		o[0] += 10
		println(o[0])
	}
	mut n := Numbers([1])
	n[0] += 5
	println(n[0])
	println(Vec{4}.x)
}
