module lib

pub struct Spot {
pub:
	name string
}

fn (a Spot) + (b Spot) Spot {
	return Spot{a.name + b.name}
}

pub fn f[T](a T, b T) bool {
	return a + b != b
}
