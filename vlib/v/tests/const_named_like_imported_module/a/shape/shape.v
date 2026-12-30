@[has_globals]
module shape

pub const sides = [3, 4]

pub enum Color {
	red
	green
}

pub struct Box {
pub mut:
	size int
}

pub fn Box.new(size int) Box {
	return Box{
		size: size
	}
}

pub fn make(size int) Box {
	return Box{
		size: size
	}
}

// clone and contains have the names of array methods.
pub fn clone() string {
	return 'module'
}

pub fn contains(side int) bool {
	return side in sides
}

pub __global counter = 10
