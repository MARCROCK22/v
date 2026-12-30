module lib

pub enum Kind {
	zero
	one
	two
}

@[flag]
pub enum Flags {
	w
	x
	y
}

pub type Alias = Kind
