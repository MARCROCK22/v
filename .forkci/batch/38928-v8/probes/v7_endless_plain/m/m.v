module m

pub const size = 3

pub struct Obj {
pub:
	list []Json = [Json{}]
	num int = size
}

pub type Json = Obj | int

pub struct Item {
pub mut:
	k int
	j Json = Json{}
}
