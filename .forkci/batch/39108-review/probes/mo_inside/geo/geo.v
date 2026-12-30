module geo

pub struct Vec {
pub mut:
	x int
}

pub fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x + 100}
}

pub fn sum() int {
	mut o := ?[]Vec([Vec{1}])
	if o != none {
		o[0] += Vec{10}
		return o[0].x
	}
	return 0
}
