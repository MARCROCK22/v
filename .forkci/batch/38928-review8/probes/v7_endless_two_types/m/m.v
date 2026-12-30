module m

pub const size = 3

pub struct Obj {
pub:
	list []Json = [Json{}]
	nums []int = [1, 2].map(it + size)
}

pub type Inner = Obj | string

pub type Json = Inner | int

pub struct Item {
pub mut:
	k int
	j Json = Json{}
}
