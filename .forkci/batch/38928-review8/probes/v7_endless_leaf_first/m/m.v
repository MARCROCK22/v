module m

pub const size = 3

pub struct Obj {
pub:
	list []Json = [Json{}]
	nums []int = [1, 2].map(it + size)
}

pub struct Leaf {}

pub type Json = Leaf | Obj | int

pub struct Item {
pub mut:
	k int
	j Json = Json{}
}
