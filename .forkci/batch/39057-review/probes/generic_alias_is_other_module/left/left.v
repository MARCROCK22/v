module left

pub struct Item {
pub:
	a int = 1
}

pub fn (i Item) name() string {
	return 'left'
}
