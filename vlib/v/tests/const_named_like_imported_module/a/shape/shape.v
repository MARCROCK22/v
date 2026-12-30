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

pub __global counter = 10
