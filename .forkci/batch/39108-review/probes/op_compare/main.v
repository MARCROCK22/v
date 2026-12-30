struct Vec {
	x int
}

fn (a Vec) == (b Vec) bool {
	return a.x % 10 == b.x % 10
}

fn (a Vec) < (b Vec) bool {
	return a.x % 10 < b.x % 10
}

fn main() {
	mut o := ?[]Vec([Vec{11}, Vec{25}])
	if o != none {
		println(o[0] == Vec{1})
		println(o[0] != Vec{1})
		println(o[1] < Vec{16})
		println(o[1] >= Vec{16})
	}
}
