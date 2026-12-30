module lib

pub struct Spot {
pub:
	name string
}

fn (p Spot) next() Spot {
	return Spot{p.name + '!'}
}

pub fn f[T](a T, b T) bool {
	return a.next() == b
}
