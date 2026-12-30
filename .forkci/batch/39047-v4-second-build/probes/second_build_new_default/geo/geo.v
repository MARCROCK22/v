module geo

pub struct Item {
pub:
	n int = 7
}

pub struct Box {
pub:
	item &Item = $new(Item)
}
