module geo

pub struct Item {
pub:
	n int = 7
}

pub const item = $zero(Item)
pub const text = $zero(string)

pub fn same(x Item) bool {
	return x == $zero(Item)
}
