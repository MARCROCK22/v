module right

pub struct Item {
pub:
	b int = 2
}

pub struct Other {
pub:
	c int = 3
}

pub fn (i Item) name() string {
	return 'right'
}
