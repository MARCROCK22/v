module geo

pub struct Vec {
pub mut:
	x int
}

pub fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x + 100}
}

pub type Vecs = []Vec
