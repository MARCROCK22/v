module mod_b

pub struct Item {
pub:
	y string
}

pub fn (i Item) str() string {
	return 'B:${i.y}'
}

pub fn make() [2]Item {
	return [Item{
		y: 'hi'
	}, Item{
		y: 'lo'
	}]!
}

pub const items = make()
