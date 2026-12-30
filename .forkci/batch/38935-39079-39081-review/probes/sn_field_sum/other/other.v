module other

pub struct Item {
pub:
	n int
}

pub type Any = int | Item

pub struct Holder {
pub:
	any Any
}

pub fn holder() Holder {
	return Holder{Item{3}}
}
