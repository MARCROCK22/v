module geo

pub const item = $zero(Item)
pub const base = start() + 1

pub struct Item {
pub:
	n int = base
}

fn start() int {
	return 6
}
