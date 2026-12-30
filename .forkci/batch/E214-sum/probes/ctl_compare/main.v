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

struct Num {
	x int
}

fn (a Num) < (b Num) bool {
	return a.x < b.x
}

fn (a Num) == (b Num) bool {
	return a.x == b.x
}

fn main() {
	mut o := ?[]Num([Num{1}, Num{2}])
	if o != none {
		println(o[0] < o[1])
		println(o[0] == Num{1})
	}
	l := [Num{1}, Num{2}]
	println(l[0] > l[1])
}
