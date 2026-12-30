module m

pub const size = 3

pub struct Obj {
pub:
	list []Json = []Json{len: 2, init: Json{}}
	nums []int = [1, 2].map(it + size)
}

pub type Json = Obj | int

pub struct Item {
pub mut:
	k int
	j Json = Json{}
}
