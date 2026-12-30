module m

pub const size = 3

pub struct Part {
pub:
	nums []int = [1, 2].map(it + size)
}

pub struct Obj {
pub:
	list []Json = [Json{}]
	part Part
}

pub type Json = Obj | int

pub struct Item {
pub mut:
	k int
	j Json = Json{}
}
