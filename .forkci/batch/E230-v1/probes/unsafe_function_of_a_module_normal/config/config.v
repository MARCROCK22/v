module config

pub struct Limits {
pub mut:
	size int
}

@[unsafe]
pub fn grow(item &Limits) {
	item.size += 5
}
