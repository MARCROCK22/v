module lib

pub struct Spot {
pub:
	name string
}

fn (p Spot) score() u8 {
	return u8(p.name.len)
}

pub fn f[T](a T) string {
	return match a.score() {
		300 { 'high' }
		else { 'low' }
	}
}
