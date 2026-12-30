module other

pub struct Base {
pub:
	n int
}

pub struct Item {
	Base
}

pub fn item() Item {
	return Item{Base{3}}
}
