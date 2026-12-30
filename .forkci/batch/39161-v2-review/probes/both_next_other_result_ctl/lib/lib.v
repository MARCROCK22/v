module lib

pub struct Spot {
pub:
	name string
}

fn (p Spot) next() int {
	return p.name.len
}

pub fn f[T](a T, b T) bool {
	return a.next() == b
}
