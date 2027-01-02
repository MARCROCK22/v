module other

pub struct Base {
pub:
	n int
}

pub fn (b Base) size() int {
	return b.n * 10
}

pub struct Item {
	Base
}

pub fn item() Item {
	return Item{Base{3}}
}

pub fn (i Item) own() int {
	return i.n
}
