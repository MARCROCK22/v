module m

pub const size = 3

pub struct Obj {
pub:
	list []string = [Json{}].map(it.type_name())
	num int = size
}

pub type Json = Obj | int

pub struct Item {
pub mut:
	k int
	j Json = Json{}
}
