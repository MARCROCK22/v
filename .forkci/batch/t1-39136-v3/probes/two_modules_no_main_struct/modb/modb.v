module modb

pub type Id = int

pub fn (i Id) str() string {
	return 'b(${int(i)})'
}

pub struct Item {
pub:
	id Id
}

pub fn show() {
	println(Item{ id: Id(7) })
}
