module m

pub enum Src {
	x = 7
	y
}

@[flag]
pub enum Perm {
	a
	b
}

pub const size = int(Src.y)
pub const bits = int(Perm.b)
pub const kind = Src.x
pub const more = size + int(Src.x)
