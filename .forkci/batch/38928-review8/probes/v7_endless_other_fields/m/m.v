module m

pub const size = 3

pub struct Part {
pub:
	x int = 7
}

pub enum Level {
	low
	high
}

pub fn one() int {
	return 1
}

pub struct Obj {
pub:
	list []Json = [Json{}]
	nums []int = [1, 2].map(it + size)
	name string = 'x'
	opt ?int = size
	keys map[string]int = {
		'a': size
	}
	fixed [2]int = [size, size]!
	part Part = Part{}
	ref &Part = &Part{}
	level Level = .high
	call fn () int = one
}

pub type Json = Obj | int

pub struct Item {
pub mut:
	k int
	j Json = Json{}
}
