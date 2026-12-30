module m

pub const size = 3

pub struct Obj {
pub:
	nums []int = [1, 2].map(it + size)
	list []Json = [Json{}, 5]
}

pub type Json = Obj | int

pub struct Item {
pub mut:
	k int
	j Json = Json{}
}
