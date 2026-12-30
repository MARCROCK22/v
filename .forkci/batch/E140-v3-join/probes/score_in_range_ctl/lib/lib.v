module lib

pub struct Spot {
pub:
	name string
}

fn (p Spot) score() u8 {
	return u8(p.name.len)
}

pub fn f[T](a T) bool {
	return a.score() in 250 .. 400
}
