module lib

pub enum Kind {
	one
	two
}

@[flag]
pub enum Flags {
	x
	y
}

pub type Alias = Kind
