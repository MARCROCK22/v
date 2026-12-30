module other

pub struct Item {
pub:
	n int
}

pub fn (i Item) str() string {
	return 'item ${i.n}'
}

pub fn (i Item) twice() int {
	return i.n * 2
}

pub type Id = int

pub fn (i Id) str() string {
	return 'other(${int(i)})'
}

pub fn ids() []Id {
	return [Id(1)]
}
