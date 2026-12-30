module m

pub struct Maker {
	n int = 40
}

pub fn (x Maker) from(n int) int {
	return x.n + n
}

pub fn (x Maker) zero() int {
	return x.n
}

pub fn Maker.from_string(s string) int {
	return s.len
}

pub fn Maker.zero_of() Maker {
	return Maker{}
}

const maker = Maker{}

pub struct Box {
pub:
	k int
	v int = Maker.from_string('abc')
}
