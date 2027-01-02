module mod_a

pub struct Item {
pub:
	x int
}

pub fn (i Item) str() string {
	return 'A:${i.x}'
}

pub fn make() [2]Item {
	return [Item{
		x: 1
	}, Item{
		x: 2
	}]!
}

pub const items = make()
